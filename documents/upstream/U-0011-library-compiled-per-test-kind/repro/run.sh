#!/bin/bash
# U-0011: a pure-Dart `dart_library` that both a `dart_test` and a `flutter_test` reach is compiled
# twice: a VM module (`<name>.kmod`) in the configuration `dart_test`'s transition sets
# (`//dart/private:vm_product=False`) and a Flutter module (`<name>.flutter.kmod`) in the
# top-level configuration. Prints, per compile of `//core`, the configuration and the arguments
# that differ, and whether the module dills are byte-identical.
#
#   run.sh [WORKDIR]            on the release tags
#   U0006=1 run.sh [WORKDIR]    without the macOS settings below
#
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), Flutter 3.47.7 for
# `pub get` (FLUTTER, default `fvm flutter`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0011}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-fvm flutter}"
mkdir -p "$WORK"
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
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi
cat > MODULE.bazel <<'EOF'
module(name = "u0011_repro")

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
use_repo(flutter, "deps", "flutter_toolchains")

register_toolchains("@flutter_toolchains//:all")

pub = use_extension("@rules_dart//dart/pub:extensions.bzl", "pub")
pub.project(lock = "//:pubspec.lock")
EOF
cat > pubspec.yaml <<'EOF'
name: u0011_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - core
  - ui
EOF
echo 'exports_files(["pubspec.lock"])' > BUILD.bazel
mkdir -p core/lib core/test ui/lib ui/test
cat > core/pubspec.yaml <<'EOF'
name: core
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dev_dependencies:
  test: any
EOF
echo "int twice(int n) => n * 2;" > core/lib/core.dart
cat > core/test/core_test.dart <<'EOF'
import 'package:core/core.dart';
import 'package:test/test.dart';

void main() => test('twice', () => expect(twice(2), 4));
EOF
cat > core/BUILD.bazel <<'EOF'
load("@rules_dart//dart:defs.bzl", "dart_library", "dart_test")

dart_library(
    name = "core",
    srcs = ["lib/core.dart"],
    package_name = "core",
    data = ["pubspec.yaml"],
    visibility = ["//visibility:public"],
)

dart_test(
    name = "core_test",
    main = "test/core_test.dart",
    deps = [":core", "@deps//:test"],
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
dev_dependencies:
  flutter_test:
    sdk: flutter
EOF
cat > ui/lib/ui.dart <<'EOF'
import 'package:core/core.dart';
import 'package:flutter/widgets.dart';

Widget label(int n) => Text('${twice(n)}', textDirection: TextDirection.ltr);
EOF
cat > ui/test/ui_test.dart <<'EOF'
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

void main() {
  testWidgets('label', (tester) async {
    await tester.pumpWidget(label(2));
    expect(find.text('4'), findsOneWidget);
  });
}
EOF
cat > ui/BUILD.bazel <<'EOF'
load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")

flutter_library(
    name = "ui",
    srcs = ["lib/ui.dart"],
    package_name = "ui",
    data = ["pubspec.yaml"],
    deps = ["//core", "@deps//:flutter"],
)

flutter_test(
    name = "ui_test",
    main = "test/ui_test.dart",
    package_name = "ui",
    deps = [":ui", "@deps//:flutter_test"],
)
EOF
"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
"${BZ[@]}" test //... --execution_log_json_file="$WORK/exec.json" --noexecution_log_sort > test.log 2>&1 || { tail -20 test.log; exit 1; }
grep -E "^Executed" test.log
python3 -I - "$WORK/exec.json" "$("${BZ[@]}" info execution_root 2>/dev/null)" <<'PY'
import hashlib, json, os, re, sys
dec = json.JSONDecoder(); buf = open(sys.argv[1]).read(); i = 0; compiles = []
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    if o.get("mnemonic") == "DartKernel" and o.get("targetLabel") == "//core:core":
        compiles.append(o)
print("== DartKernel spawns of //core: %d" % len(compiles))
root = sys.argv[2]
norm = lambda s: re.sub(r"bazel-out/[^/]+/", "bazel-out/CFG/", s).replace(".flutter.", ".")
args = []
for c in compiles:
    out = [o["path"] for o in c["actualOutputs"] if o["path"].endswith(".dill")]
    params = [a[1:] for a in c["commandArgs"] if a.startswith("@")]
    lines = open(os.path.join(root, params[0])).read().split("\n") if params else c["commandArgs"]
    args.append([norm(l) for l in lines])
    digest = hashlib.sha256(b"".join(open(os.path.join(root, p), "rb").read() for p in sorted(out))).hexdigest()[:16]
    print("  %s  dills: %s  sha256 %s" % (out[0].split("/")[1], ", ".join(p.rsplit("/", 2)[-2] + "/" + p.rsplit("/", 1)[-1] for p in sorted(out)), digest))
if len(args) == 2:
    a, b = args
    print("== arguments only in the first: %s" % [x for x in a if x not in b])
    print("== arguments only in the second: %s" % [x for x in b if x not in a])
PY
