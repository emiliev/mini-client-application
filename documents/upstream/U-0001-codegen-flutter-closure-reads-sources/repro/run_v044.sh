#!/bin/bash
# U-0001 re-test on rules_dart-v0.44.0 / rules_flutter-v0.49.0 (T-0093; the v0.38 version is run_v038.sh).
# rules_dart-v0.38.0 / rules_flutter-v0.42.0 removed
# `dart_codegen`; code generation is `dart_build_runner`, one stock build_runner action per package
# (mnemonic DartBuildRunner, a persistent worker). The question U-0001 asked stays the same: does a
# body-only edit in a library of the generator's closure re-run the generator action?
#
#   run_v044.sh [WORKDIR]          the repro (with the two settings below)
#   U0006=1 run_v044.sh [WORKDIR]  without them: on macOS arm64 the fetch fails in the pub scanner
#                                  (exit 137), upstream draft U-0006
#
# Workspace (one pub workspace, one lock):
#   core        pure-Dart library
#   ui          flutter_library over core
#   model_pure  json_serializable model whose deps are pure Dart (core)            (control)
#   model_ui    the same model; its deps also reach Flutter (core, ui, sky_engine)
# Three body-only edits in core, each followed by a build with a JSON execution log (no disk
# cache); prints the DartBuildRunner spawns that executed per edit.
# Expected (fixed): 0 per edit for both models (core's API did not change).
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options) and FVM with Flutter
# 3.47.7 (FLUTTER, default `fvm flutter`); pub get runs --offline (the pub cache must hold
# build_runner 2.16.2, json_serializable 6.14.1 and json_annotation 4.12.0).
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0001-v044}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-fvm flutter}"
mkdir -p "$WORK"/{core,ui,model_pure,model_ui}/lib
cd "$WORK"
echo "== workspace: $WORK"

echo "9.3.0" > .bazelversion
echo '{"flutter": "3.47.7"}' > .fvmrc
cat > .bazelrc <<'EOF'
common --java_runtime_version=remotejdk_25
common --tool_java_language_version=25
common --tool_java_runtime_version=remotejdk_25
common --incompatible_exclude_starlark_flags_from_exec_config
build --disk_cache=
EOF
# The two settings the downstream repository needs on macOS arm64 with these releases (F-0093, U-0006).
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "u0001_repro_v044")

bazel_dep(name = "ai_rules_dart", version = "0.44.0", repo_name = "rules_dart")
bazel_dep(name = "ai_rules_flutter", version = "0.49.0", repo_name = "rules_flutter")

archive_override(
    module_name = "ai_rules_dart",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_dart-v0.44.0/rules_dart-v0.44.0.tar.gz"],
    integrity = "sha256-clUNo0MW/MnABNXZjp1FzRZxYNhYVF3aygNT5TvhQy8=",
    strip_prefix = "rules_dart-0.44.0",
)

archive_override(
    module_name = "ai_rules_flutter",
    urls = ["https://github.com/Mivr/ai_rules_dart/releases/download/rules_flutter-v0.49.0/rules_flutter-v0.49.0.tar.gz"],
    integrity = "sha256-JImfkQ8a/2kqknTW+Qnwj8O+o4plbcEszdvF6hlmN30=",
    strip_prefix = "rules_flutter-0.49.0",
)

EOF
if [[ -z "${U0006:-}" ]]; then
  printf 'dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")\ndart.toolchain(dart_version = "3.13.5")\n\n' >> MODULE.bazel
fi
cat >> MODULE.bazel <<'EOF'
flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")
flutter.toolchain(flutter_version = "3.47.7")
flutter.pub(name = "deps", lock = "//:pubspec.lock")
use_repo(flutter, "deps", "flutter_sky_engine", "flutter_toolchains")

register_toolchains("@flutter_toolchains//:all")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.from_lock(name = "build_deps", lock = "//:pubspec.lock")
use_repo(pub, "build_deps")
EOF

cat > pubspec.yaml <<'EOF'
name: u0001_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - core
  - ui
  - model_pure
  - model_ui
dev_dependencies:
  build_runner: 2.16.2
  json_serializable: 6.14.1
  # json_serializable 6.14.1 does not compile against source_helper 1.4.0 (duplicate extension
  # members); pin what the downstream repository's build_runner overlay locks.
  source_helper: 1.3.13
  analyzer: 14.5.0
EOF
cat > BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "build_runner_sdk_summary")

exports_files(["pubspec.lock"])

build_runner_sdk_summary(
    name = "flutter_sdk_summary",
    embedder = "@flutter_sky_engine//:sky_engine",
    runner = "@build_deps//build_runner:runner",
    visibility = ["//visibility:public"],
)
EOF

# core: a pure-Dart library whose body the edits change.
cat > core/pubspec.yaml <<'EOF'
name: core
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
EOF
cat > core/lib/core.dart <<'EOF'
/// The edited library: only the body of [label] changes between builds.
String label(int n) {
  return 'item $n';
}
EOF
cat > core/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library")

dart_library(
    name = "core",
    srcs = glob(["lib/**/*.dart"]),
    package_name = "core",
    visibility = ["//visibility:public"],
)
EOF

cat > ui/pubspec.yaml <<'EOF'
name: ui
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  core: any
  flutter:
    sdk: flutter
EOF
cat > ui/lib/ui.dart <<'EOF'
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';

/// A widget over core, so ui's closure reaches Flutter.
class ItemLabel extends StatelessWidget {
  const ItemLabel(this.n, {super.key});
  final int n;
  @override
  Widget build(BuildContext context) => Text(label(n));
}
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library")

flutter_library(
    name = "ui",
    srcs = glob(["lib/**/*.dart"]),
    data = ["pubspec.yaml"],
    package_name = "ui",
    visibility = ["//visibility:public"],
    deps = ["//core", "@deps//:flutter"],
)
EOF

model() {  # model <dir> <with_ui: 0|1>
  local d="$1" ui="$2"
  cat > "$d/pubspec.yaml" <<EOF
name: $d
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  core: any
  json_annotation: 4.12.0
$([[ $ui == 1 ]] && printf '  ui: any\n  flutter:\n    sdk: flutter\n')
dev_dependencies:
  build_runner: 2.16.2
  json_serializable: 6.14.1
EOF
  cat > "$d/lib/item.dart" <<EOF
import 'package:core/core.dart';
import 'package:json_annotation/json_annotation.dart';
$([[ $ui == 1 ]] && echo "import 'package:ui/ui.dart';")

part 'item.g.dart';

@JsonSerializable()
class Item {
  Item(this.id, this.count);
  factory Item.fromJson(Map<String, dynamic> json) => _\$ItemFromJson(json);
  final String id;
  final int count;
  Map<String, dynamic> toJson() => _\$ItemToJson(this);
  String get title => label(count);
$([[ $ui == 1 ]] && echo "  Object get widget => ItemLabel(count);")
}
EOF
  local summary="" deps='"//core", "@deps//:json_annotation"' lib_rule=dart_library lib_load='load("@rules_dart//dart:defs.bzl", "dart_build_runner", "dart_library")'
  if [[ $ui == 1 ]]; then
    summary='    sdk_summary = "//:flutter_sdk_summary",'
    deps='"//core", "//ui", "@deps//:json_annotation", "@deps//:flutter"'
    lib_rule=flutter_library
    lib_load='load("@rules_dart//dart:defs.bzl", "dart_build_runner")
load("@rules_flutter//flutter:defs.bzl", "flutter_library")'
  fi
  cat > "$d/BUILD.bazel" <<EOF
$lib_load

dart_build_runner(
    name = "gen",
    outs = ["lib/item.g.dart"],
    runner = "@build_deps//build_runner",
$summary
    deps = [$deps],
)

$lib_rule(
    name = "$d",
    srcs = glob(["lib/**/*.dart"], exclude = ["lib/item.g.dart"]) + [":lib/item.g.dart"],
    package_name = "$d",
    deps = [$deps],
)
EOF
}
model model_pure 0
model model_ui 1

echo "== pub get"
"${FLUTTER[@]}" pub get --offline >/dev/null

TARGETS=(//model_pure:model_pure //model_ui:model_ui)
echo "== clean build"
"${BZ[@]}" build --lockfile_mode=update "${TARGETS[@]}" 2>&1 | tail -2

count() {  # count <exec log>: executed DartBuildRunner spawns per target
  python3 -I - "$1" <<'PY'
import json, sys
dec, s, i, n = json.JSONDecoder(), open(sys.argv[1]).read(), 0, {}
while i < len(s):
    while i < len(s) and s[i].isspace():
        i += 1
    if i >= len(s):
        break
    o, i = dec.raw_decode(s, i)
    if o.get('mnemonic') == 'DartBuildRunner':
        t = o.get('targetLabel', '?')
        n[t] = n.get(t, 0) + 1
print('  DartBuildRunner spawns executed:', dict(sorted(n.items())) or 'none')
PY
}

for k in 1 2 3; do
  sed -i.bak "s/return 'item[^']*'/return 'item v$k \$n'/" core/lib/core.dart && rm -f core/lib/core.dart.bak
  echo "== body edit $k in core: $(grep return core/lib/core.dart | tr -s ' ')"
  "${BZ[@]}" build --lockfile_mode=update --execution_log_json_file="$WORK/exec-$k.json" --noexecution_log_sort "${TARGETS[@]}" 2>&1 | grep -E 'processes|ERROR' | tail -2
  count "$WORK/exec-$k.json"
done
"${BZ[@]}" shutdown >/dev/null 2>&1 || true
