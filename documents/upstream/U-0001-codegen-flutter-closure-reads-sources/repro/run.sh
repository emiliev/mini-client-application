#!/bin/bash
# Minimal reproduction for U-0001 (T-0082): a `dart_codegen` action whose deps reach Flutter
# (sky_engine) resolves every dependency from source instead of from analyzer summaries, so a
# body-only edit in any library of its closure re-runs it.
#
#   run.sh [WORKDIR]
#
# Writes an e2e-style workspace pinned to the UPSTREAM tags (ai_rules_dart v0.28.3,
# ai_rules_flutter v0.30.2, Flutter 3.47.7), builds it, makes three body-only edits in a pure-Dart
# library `core`, rebuilds after each with a JSON execution log and prints which spawns ran:
#
#   //model_pure:item_json  json_serializable over a model whose deps are pure Dart  (control)
#   //model_ui:item_json    the same model; its deps also reach a flutter_library (sky_engine)
#
# Expected: neither codegen action re-runs (core's API did not change; its summary is identical).
# Actual (Bazel 9.3.0, macOS arm64): see ../evidence.md.
# RULES_DART=<ai_rules_dart checkout> builds against a local checkout (the patched behaviour).
# Needs: bazelisk (BAZEL, default `bazelisk`; may carry startup options), Flutter 3.47.7 for
# `flutter pub get` (FLUTTER, default `flutter`). The Bazel server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0001}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-flutter}"
mkdir -p "$WORK"/{core,ui,model_pure,model_ui}/lib
cd "$WORK"
echo "== workspace: $WORK"

echo "9.3.0" > .bazelversion
cat > MODULE.bazel <<'EOF'
module(name = "u0001_repro")

bazel_dep(name = "ai_rules_dart", version = "0.28.3", repo_name = "rules_dart")
bazel_dep(name = "ai_rules_flutter", version = "0.30.2", repo_name = "rules_flutter")

git_override(
    module_name = "ai_rules_dart",
    commit = "e7163aab8f9171f54693cd1b99feb7d3cee9602d",  # v0.28.3
    remote = "https://github.com/Mivr/ai_rules_dart.git",
)

git_override(
    module_name = "ai_rules_flutter",
    commit = "876e263d65ca3eb33e4b05f9b0dc55affc5b3887",  # v0.30.2
    remote = "https://github.com/Mivr/ai_rules_flutter.git",
)

flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(
    name = "pub_deps",
    lock = "//:pubspec.lock",
)
use_repo(flutter, "flutter_toolchains", "pub_deps")

register_toolchains("@flutter_toolchains//:all")
EOF

cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --experimental_shrink_worker_pool
EOF
# RULES_DART=<checkout>: build against a local ai_rules_dart (e.g. with the proposed change applied).
if [[ -n "${RULES_DART:-}" ]]; then
  echo "common --override_module=ai_rules_dart=$RULES_DART" >> .bazelrc
  echo "== ai_rules_dart from $RULES_DART"
fi

cat > pubspec.yaml <<'EOF'
name: u0001_repro
publish_to: none
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
  json_annotation: ^4.9.0
EOF
touch BUILD.bazel

cat > core/lib/core.dart <<'EOF'
/// A pure-Dart utility. The repro edits only this function's body.
String greet(String name) {
  return 'Hello, $name';
}
EOF
cat > core/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "core",
    package_name = "core",
    srcs = ["lib/core.dart"],
    language_version = "3.13",
    visibility = ["//visibility:public"],
)
EOF

cat > ui/lib/ui.dart <<'EOF'
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';

/// A Flutter widget: puts sky_engine into the closure of whatever depends on it.
class Greeting extends StatelessWidget {
  const Greeting({super.key});

  @override
  Widget build(BuildContext context) =>
      Text(greet('world'), textDirection: TextDirection.ltr);
}
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "ui",
    package_name = "ui",
    srcs = ["lib/ui.dart"],
    language_version = "3.13",
    visibility = ["//visibility:public"],
    deps = ["//core", "@pub_deps//:flutter"],
)
EOF

# Two identical models; only the deps of their staging library differ.
for m in model_pure model_ui; do
  cat > "$m/lib/item.dart" <<'EOF'
import 'package:core/core.dart';
import 'package:json_annotation/json_annotation.dart';

part 'item.g.dart';

@JsonSerializable()
class Item {
  Item(this.name);

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  final String name;

  Map<String, dynamic> toJson() => _$ItemToJson(this);

  String get label => greet(name);
}
EOF
  extra=""
  if [[ $m == model_ui ]]; then extra='"//ui", '; fi
  cat > "$m/BUILD.bazel" <<EOF
load("@rules_dart//dart:defs.bzl", "dart_codegen", "dart_library")

dart_library(
    name = "_stage",
    package_name = "$m",
    srcs = ["lib/item.dart"],
    language_version = "3.13",
    deps = ["//core", ${extra}"@pub_deps//:json_annotation"],
)

dart_codegen(
    name = "item_json",
    package_name = "$m",
    src = "lib/item.dart",
    generator_bin = "@rules_dart//dart/ext/json_serializable:shim",
    language_version = "3.13",
    output_suffixes = [".json_serializable.g.part"],
    deps = [":_stage"],
)
EOF
done

"${FLUTTER[@]}" pub get >/dev/null
trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
TARGETS=(//model_pure:item_json //model_ui:item_json)
"${BZ[@]}" build "${TARGETS[@]}"
for v in 1 2 3; do
  sed -i.bak "s/return 'Hello[^']*'/return 'Hello v$v, \$name'/" core/lib/core.dart
  rm core/lib/core.dart.bak
  "${BZ[@]}" build --execution_log_json_file="$WORK/exec-$v.json" --noexecution_log_sort \
    "${TARGETS[@]}" >/dev/null 2>&1
  echo "== core body edit $v: spawns executed (count, mnemonic, target)"
  python3 -I - "$WORK/exec-$v.json" <<'EOF'
import collections, json, sys
dec, buf, c = json.JSONDecoder(), open(sys.argv[1]).read(), collections.Counter()
i = 0
while True:
    while i < len(buf) and buf[i].isspace():
        i += 1
    if i >= len(buf):
        break
    sp, i = dec.raw_decode(buf, i)
    if not sp.get("cacheHit"):
        c[(sp.get("mnemonic"), sp.get("targetLabel"))] += 1
for (m, l), n in sorted(c.items(), key=lambda x: x[0][1]):
    print("  %d %s %s" % (n, m, l))
EOF
done
