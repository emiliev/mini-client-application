#!/bin/bash
# In a project's package, `flutter_test` (and `dart_test`) add every non-Dart file under
# `test/` to the `data` of every test of the package (`project_test_files`), so editing one test's
# fixture re-runs every test of the package, and there is no way to opt a test out.
#
#   run.sh [WORKDIR]            on the release tags
#   U0006=1 run.sh [WORKDIR]    without the macOS settings below
#
# Workspace: one Flutter package `p` with three tests:
#   a_test reads test/fixtures/a.json; b_test and c_test read no file.
# It builds and runs all three, edits test/fixtures/a.json, runs them again with a JSON execution
# log (no disk cache) and prints which tests ran. Then it moves the fixture into a Bazel package of
# its own (test/fixtures/BUILD.bazel), names it in a_test's `data`, and repeats the edit: the
# workspace-side workaround.
# Expected: an edit of a.json re-runs a_test only. Actual: all three.
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options), Flutter 3.47.7 for
# `pub get` (FLUTTER, default `fvm flutter`; --offline). The server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0010}"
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
module(name = "u0010_repro")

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
EOF
cat > pubspec.yaml <<'EOF'
name: u0010_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
  - p
EOF
echo 'exports_files(["pubspec.lock"])' > BUILD.bazel
mkdir -p p/lib p/test/fixtures
rm -f p/test/fixtures/BUILD.bazel  # left by the workaround half of an earlier run in this directory
cat > p/pubspec.yaml <<'EOF'
name: p
publish_to: none
resolution: workspace
environment:
  sdk: ^3.13.0
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
EOF
echo "int answer() => 42;" > p/lib/p.dart
echo '{"v": 1}' > p/test/fixtures/a.json
cat > p/test/a_test.dart <<'EOF'
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('reads its fixture', () {
    expect(File('test/fixtures/a.json').readAsStringSync(), contains('"v"'));
  });
}
EOF
for t in b c; do
  cat > "p/test/${t}_test.dart" <<'EOF'
import 'package:flutter_test/flutter_test.dart';
import 'package:p/p.dart';

void main() {
  test('reads no file', () => expect(answer(), 42));
}
EOF
done
write_build() {  # write_build <a_test data>
  {
    echo 'load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")'
    echo
    echo 'flutter_library(name = "p", srcs = ["lib/p.dart"], data = ["pubspec.yaml"], package_name = "p", deps = ["@deps//:flutter"])'
    for t in a b c; do
      data=""; [[ $t == a ]] && data="$1"
      echo
      echo "flutter_test(name = \"${t}_test\", main = \"test/${t}_test.dart\", package_name = \"p\", $data deps = [\":p\", \"@deps//:flutter_test\"])"
    done
  } > p/BUILD.bazel
}
write_build ""
"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
ran() {  # ran <log name>: the tests whose run executed in that build
  python3 -I - "$WORK/$1.json" <<'PY'
import json, sys
dec = json.JSONDecoder(); buf = open(sys.argv[1]).read(); i = 0; runs = []
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    if o.get("mnemonic") == "TestRunner": runs.append(o.get("targetLabel"))
print("  tests run: %d  %s" % (len(runs), " ".join(sorted(runs))))
PY
}
step() {  # step <name> <value>: edit a.json, test with an exec log
  echo "{\"v\": $2}" > p/test/fixtures/a.json
  "${BZ[@]}" test //... --execution_log_json_file="$WORK/$1.json" --noexecution_log_sort > "$1.log" 2>&1 || { tail -20 "$1.log"; exit 1; }
  ran "$1"
}
echo "== as the rules lay it out (every test/ fixture is data of every test of the package)"
"${BZ[@]}" test //... > warm1.log 2>&1 || { tail -20 warm1.log; exit 1; }
step edit1 2
echo "== workaround: the fixture in a Bazel package of its own, named by the test that reads it"
echo 'exports_files(["a.json"])' > p/test/fixtures/BUILD.bazel
write_build 'data = ["//p/test/fixtures:a.json"],'
"${BZ[@]}" test //... > warm2.log 2>&1 || { tail -20 warm2.log; exit 1; }
step edit2 3
