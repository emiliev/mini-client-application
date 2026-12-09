#!/bin/bash
# Every `flutter_test` bundles its own `flutter_assets/` tree (one `FlutterAssets` action per
# test), although a test without a `pubspec` bundles the same bytes as every other one.
#
#   run.sh [WORKDIR]                                     the cost on the release tags
#   PATCH=/abs/path/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch run.sh [WORKDIR]
#                                                        the same workspace with the proposed change,
#                                                        a root `flutter_test_assets` and the flag set.
#                                                        PATCH is the repository-relative patch that
#                                                        accompanies this report (`git am` on the tag;
#                                                        applied here with patch_strip = 2), not a copy
#                                                        relative to `rules_flutter/`
#   U0006=1 run.sh [WORKDIR]                             without the two macOS settings below
#
# Workspace: one pub workspace with N = 8 packages, each with one `flutter_library` and one
# pubspec-less `flutter_test` (a `MaterialApp` with a button tapped, so the ink sparkle shader of
# the bundle is loaded). Prints, for the tests of 1, 2, 4 and 8 packages, the `FlutterAssets`
# actions in their graph (aquery), then runs all 8 tests with a JSON execution log (no disk cache)
# and prints the executed `FlutterAssets` spawns, the number of distinct trees the tests ran with,
# and the test result.
# Expected (fixed): one bundle, whatever N is. Actual on rules_flutter-v0.49.0: N bundles, all
#   byte-identical.
# Needs: bazelisk (BAZEL, default `bazelisk`, may carry startup options) and Flutter 3.47.7 for
# `pub get` (FLUTTER, default `fvm flutter`; it runs --offline, so the pub cache must hold the
# packages flutter_test pins). The Bazel server is shut down at the end.
set -euo pipefail
WORK="${1:-$(mktemp -d)/u0007}"
read -r -a BZ <<< "${BAZEL:-bazelisk}"
read -r -a FLUTTER <<< "${FLUTTER:-fvm flutter}"
PATCH="${PATCH:-}"
N=8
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
# The two settings macOS arm64 needs with these releases (the macOS `dartaotruntime` issue).
if [[ -z "${U0006:-}" ]]; then echo "common --repo_env=RULES_DART_TOOLS=source" >> .bazelrc; fi

patches=""
if [[ -n "$PATCH" ]]; then
  mkdir -p patches
  cp "$PATCH" patches/0001-shared-test-assets.patch
  echo 'exports_files(glob(["*.patch"]))' > patches/BUILD.bazel
  patches='    patch_strip = 2,  # the patch is relative to the repository root, the archive is rules_flutter/
    patches = ["//patches:0001-shared-test-assets.patch"],'
  echo "common --@rules_flutter//flutter:test_assets=//:test_assets" >> .bazelrc
fi
cat > MODULE.bazel <<EOF
module(name = "u0007_repro")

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
$patches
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

members=""
for i in $(seq 1 $N); do members="$members  - p$i"$'\n'; done
cat > pubspec.yaml <<EOF
name: u0007_root
publish_to: none
environment:
  sdk: ^3.13.0
workspace:
$members
EOF
{
  echo 'exports_files(["pubspec.lock"])'
  if [[ -n "$PATCH" ]]; then
    cat <<'EOF'

load("@rules_flutter//flutter:defs.bzl", "flutter_test_assets")

flutter_test_assets(
    name = "test_assets",
    testonly = True,
    deps = ["@deps//:flutter_test"],
)
EOF
  fi
} > BUILD.bazel
if [[ -n "$PATCH" ]]; then  # load() first
  python3 -I -c 'import sys; s=open("BUILD.bazel").read(); l="load(\"@rules_flutter//flutter:defs.bzl\", \"flutter_test_assets\")\n"; open("BUILD.bazel","w").write(l+s.replace("\n"+l,"",1))'
fi

for i in $(seq 1 $N); do
  mkdir -p "p$i/lib" "p$i/test"
  cat > "p$i/pubspec.yaml" <<EOF
name: p$i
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
  cat > "p$i/lib/p$i.dart" <<EOF
import 'package:flutter/material.dart';

/// A button that counts its taps.
class Counter$i extends StatefulWidget {
  const Counter$i({super.key});
  @override
  State<Counter$i> createState() => _Counter${i}State();
}

class _Counter${i}State extends State<Counter$i> {
  int _n = 0;
  @override
  Widget build(BuildContext context) =>
      ElevatedButton(onPressed: () => setState(() => _n++), child: Text('\$_n'));
}
EOF
  cat > "p$i/test/p${i}_test.dart" <<EOF
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:p$i/p$i.dart';

void main() {
  testWidgets('a tap counts', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Counter$i())));
    await tester.tap(find.byType(ElevatedButton));
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
  });
}
EOF
  cat > "p$i/BUILD.bazel" <<EOF
load("@rules_flutter//flutter:defs.bzl", "flutter_library", "flutter_test")

flutter_library(
    name = "p$i",
    srcs = glob(["lib/**/*.dart"]),
    data = ["pubspec.yaml"],
    package_name = "p$i",
    deps = ["@deps//:flutter"],
)

flutter_test(
    name = "p${i}_test",
    main = "test/p${i}_test.dart",
    package_name = "p$i",
    deps = [":p$i", "@deps//:flutter", "@deps//:flutter_test"],
)
EOF
done

"${FLUTTER[@]}" pub get --offline > pub_get.log 2>&1 || { cat pub_get.log; exit 1; }

trap '"${BZ[@]}" shutdown >/dev/null 2>&1 || true' EXIT
echo "== FlutterAssets actions in the graph of the tests of the first k packages (aquery)"
for k in 1 2 4 8; do
  set_expr="$(for i in $(seq 1 $k); do printf '//p%s:p%s_test ' "$i" "$i"; done)"
  q="mnemonic(\"FlutterAssets\", deps(set($set_expr)))"
  n="$("${BZ[@]}" aquery "$q" --output=summary 2>/dev/null | sed -n 's/^\([0-9][0-9]*\) total actions\{0,1\}\.$/\1/p')"
  echo "  tests=$k  FlutterAssets=${n:-0}"
done

echo "== bazel test //... (clean first, exec log, no disk cache)"
"${BZ[@]}" clean > /dev/null 2>&1  # a second run in the same directory measures the same as the first
rc=0
"${BZ[@]}" test //... --execution_log_json_file="$WORK/exec.json" --noexecution_log_sort > test.log 2>&1 || rc=$?
# From the execution log: the FlutterAssets spawns, and the tree each test ran with (its
# FLUTTER_TEST_ASSETS); then the distinct contents of those trees. Stale trees of an earlier run in
# the output tree are not counted, because only the trees the tests named are read.
python3 -I - "$WORK/exec.json" "$("${BZ[@]}" info bazel-bin 2>/dev/null)" <<'PY'
import hashlib, json, os, sys
dec = json.JSONDecoder(); buf = open(sys.argv[1]).read(); i = 0; bundles = 0; trees = {}
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    if o.get("mnemonic") == "FlutterAssets":
        bundles += 1
    if o.get("mnemonic") == "TestRunner":
        for inp in o.get("inputs", []):
            path = inp["path"]
            if "_flutter_assets" not in path:
                continue
            tree = path.split("_flutter_assets")[0] + "_flutter_assets"
            # Name a tree by its path under bazel-bin, whether the input is the output itself or
            # the test's runfiles link to it.
            if ".runfiles/" in tree:
                tree = tree.split(".runfiles/", 1)[1].split("/", 1)[1]
            elif "/bin/" in tree:
                tree = tree.split("/bin/", 1)[1]
            trees.setdefault(tree, set()).add(o.get("targetLabel"))
def digest(tree):
    h = hashlib.sha256()
    for root, _, files in sorted(os.walk(tree)):
        for f in sorted(files):
            full = os.path.join(root, f)
            h.update(os.path.relpath(full, tree).encode()); h.update(open(full, "rb").read())
    return h.hexdigest()
contents = {digest(os.path.join(sys.argv[2], t)) for t in trees}
tests = set().union(*trees.values()) if trees else set()
print("  executed FlutterAssets spawns: %d" % bundles)
print("  asset trees the %d tests ran with: %d, distinct contents: %d" % (len(tests), len(trees), len(contents)))
PY
grep -E "^Executed|tests? pass|FAILED" test.log | tail -3
exit $rc
