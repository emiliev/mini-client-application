## Summary
`flutter_test` runs one `FlutterAssets` action per test (`flutter/private/flutter_test.bzl`, `_flutter_test_assets`). A test without a `pubspec` bundles a synthesized project (`flutter_bundle.bzl`, `_bundle_pubspec`: `name: <package_name>`), which names no asset and depends on no package. So the tool writes the same tree for every such test:
- the framework's shaders (`ink_sparkle.frag`, `stretch_effect.frag`), compiled again each time;
- an empty `AssetManifest.bin` and `FontManifest.json`;
- `NOTICES.Z` from the licences of the packages of the test's closure.

In a 343-test Flutter repository (144 packages):
- the 343 actions wrote **2 distinct trees**, which differ by one package name in `NOTICES` (a dev dependency some tests reach);
- each action staged 814 to 1,004 inputs;
- by spawn time it was the second-largest mnemonic of a clean `bazel test //...` after the test runs themselves, about 12 % of the summed spawn time (a loaded machine; relative only).

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh` writes a pub workspace pinned to the release archives above. It has 8 packages, each with one `flutter_library` and one pubspec-less `flutter_test` (a `MaterialApp` with a button tapped, so the bundle's ink sparkle shader is loaded). It prints the `FlutterAssets` actions in the graph of the tests of 1, 2, 4 and 8 packages (aquery). Then it runs `bazel test //...` with an execution log and no disk cache, and prints:
- the executed `FlutterAssets` spawns;
- the number of distinct asset trees.

On macOS arm64 it adds the two settings of the separate macOS issue #191 (`dart.toolchain(dart_version = "3.13.5")`, `--repo_env=RULES_DART_TOOLS=source`); `U0006=1` leaves them out.

```
== FlutterAssets actions in the graph of the tests of the first k packages (aquery)
  tests=1  FlutterAssets=1
  tests=2  FlutterAssets=2
  tests=4  FlutterAssets=4
  tests=8  FlutterAssets=8
== bazel test //... (clean first, exec log, no disk cache)
  executed FlutterAssets spawns: 8
  asset trees the 8 tests ran with: 8, distinct contents: 1
Executed 8 out of 8 tests: 8 tests pass.
```

## Expected and actual
| Flow | Metric | Expected | Actual |
|---|---|---|---|
| N pubspec-less `flutter_test` targets | `FlutterAssets` actions | one per distinct tree (1 here) | N |
| clean `bazel test //...`, 343 Flutter tests | `FlutterAssets` spawns / distinct trees | 1 or 2 | 343 / 2 |
| one image edit in a package 219 tests reach | `FlutterAssets` re-runs | as many as there are distinct trees | 219 (and 16 test runs), with byte-identical trees |

## Analysis
- **Where.** `flutter/private/flutter_test.bzl` `_flutter_test_assets` calls `flutter_bundle(ctx, …, target_platform = "tester", mode = "debug")` for every test. `flutter_bundle.bzl` `_common_args` passes:
  - the test's own `--label` and `--project`, and the synthesized `<name>_bundle/pubspec.yaml` when there is no `pubspec`;
  - a `--package` per package of the closure, and as inputs every package's files and `lib/` resources (`transitive_package_files`, `transitive_resources`).
- **Why each test has its own.** The tree is a per-target output (`declare_flutter_assets_dir`: `<name>_flutter_assets`), and the command line names the target. So no two tests share an action key or an output, and no cache can deduplicate them, even when the bytes are equal.
- **Why the bytes are equal.**
  - A synthesized root has no `dependencies`, so the tool's package graph from the root reaches no package. No package's assets or fonts are bundled. In our repository every one of the 343 trees has the same `AssetManifest.bin` and `FontManifest.json`, although the bundles of 219 of them take a package's 72 images as inputs.
  - What does vary is `NOTICES`: the tool's licence collector reads every package of the package config, so a test whose closure reaches one more licensed package gets one more name.
- **Why it was written that way.** `flutter test` bundles per project, and the rule mirrors it per target (the comment in `_flutter_test_assets`: "as `flutter test` builds it"). That is right for a test with a pubspec of its own. Without one, the per-target bundle only repeats the same work.
- **What it costs.** In our repository, an asset edit re-runs `FlutterAssets` for every test whose closure holds the edited package: 219 spawns. Each one stages its closure's package files (800 to 1,000 inputs) and compiles the two framework shaders with `impellerc`.

## Proposed change
Changelog: `flutter_test_assets` with `//flutter:test_assets` shares one asset tree across tests

- **A new rule, `flutter_test_assets`**, bundles the tester's debug tree once, from its own `deps`, `pub_packages` and the other `BUNDLE_ATTRS`.
- **A new label flag, `//flutter:test_assets`**, names one. Its default is `//flutter/private:no_test_assets`, which provides no tree, so nothing changes unless a repository sets the flag.
- **With the flag set**, a `flutter_test` whose own tree would hold nothing of its own runs with the shared tree and registers no `FlutterAssets` action. "Nothing of its own" means:
  - no `pubspec`, `pubspec_srcs` or `asset_transformers`;
  - no `build_name` or `build_number`;
  - no native-assets manifest.

  Any other test bundles its own, as before.
- **Behaviour change, only with the flag set.** A test that uses the shared tree sees the shared target's `NOTICES`, not one built from its own closure. The licences listed are those of the shared target's `deps` and `pub_packages`.
  - A test whose closure reaches a licensed package the shared target lacks would not find that licence in `LicenseRegistry`.
  - A test whose closure lacks one the shared target has would find an extra one.

  Downstream, 181 of 343 tests now list one more package (`mocktail`) under an existing licence text; no test there reads `NOTICES`. Everything else in the tree is the same bytes: the shaders, `AssetManifest.bin` and `FontManifest.json`. A pubspec-less test bundles no package's assets or fonts either way. The README says this. A repository that needs a test's own `NOTICES` gives that test a `pubspec` or leaves the flag unset. The drift is lasting: a test that later reads `LicenseRegistry` or opens `showLicensePage`, or a licensed dev dependency added later, sees the shared target's notices until that test gets a `pubspec` or the shared target gets the new package in its `deps`.

The patch with the change and its tests is attached at the end of this issue; it applies with `git am` to `rules_flutter-v0.49.0`. We can open it as a pull request if you prefer that.

**Not in this change, and why.**
- **Choosing the shared tree automatically.** The rules could decide that a test's tree equals another's only by comparing their closures' licensed packages at analysis, which means flattening every test's package files. An explicit target keeps the rule simple and the choice visible.
- **`FlutterExtractLibraryTags`**, the other per-test action. Its input is each test's own entry file, so its outputs cannot be shared. Moving the scan into the runner would put the entry file into the test action's inputs, so a comment-only edit of a test file would re-run the test instead of stopping at an unchanged JSON file. Its share of spawn time is about 1 %.

## Validation
- **The repro with the patch** (`PATCH=…`, a root `flutter_test_assets` over `flutter_test`, the flag set): 1 `FlutterAssets` action for 1, 2, 4 and 8 tests; 1 executed; 8 of 8 tests pass.
- **Fork tests:**
  - `//flutter/tests:test_assets_flag_test`, four analysis tests:
    - a pubspec-less test under the flag runs with the shared tree, which is in its runfiles and in `FLUTTER_TEST_ASSETS`, and registers no bundle;
    - a test whose pubspec names an asset keeps its own bundle under the flag, and that bundle reads the asset;
    - without the flag a test bundles its own;
    - `flutter_test_assets` registers one bundle and provides its tree.
  - `//flutter/tests:all` passes (1,244 pass, 21 skipped on macOS).
- **On a downstream consumer** (144 packages, 343 Flutter and 157 Dart tests; no disk cache; the flag set to a root `flutter_test_assets` over `flutter_test` and `mocktail`):

  | `bazel test //...` | Spawns before | Spawns after | `FlutterAssets` before → after |
  |---|---|---|---|
  | clean | 3,591 | 3,249 | 343 → 1 |
  | a body edit in a leaf library | 43 | 43 | 0 → 0 |
  | one image edit in a fixture package | 235 | 16 | 219 → 0 |

  The same 5,592 JUnit cases in 500 targets, all passing, before and after. The same 16 tests re-run after the image edit either way: the ones that read it.
- **Timed on that consumer** (one Apple M4 Pro, on mains power, nothing else building; each cell is interleaved before/after pairs in ABBA order on two private clones with their own output bases; medians):

  | `bazel test //...` | Pairs | Wall before | Wall after | CPU before | CPU after |
  |---|---|---|---|---|---|
  | one image edit in a fixture package | 4 | 14.4 s | 5.5 s | 146 s | 37 s |
  | clean | 6 | 130.4 s | 123.5 s | 1,055 s | 892 s |
  | a body edit in a leaf library (control) | 4 | 16.3 s | 14.9 s | 109 s | 109 s |
  | null build, warm server | 6 | 0.4 s | 0.4 s | | |

  The image edit is the steady result (0.38× wall in every pair, 0.37 to 0.38). The clean build's CPU saving is steady too (0.84×, 0.82 to 0.86 over the six pairs); its wall-clock ratio is noisy, 0.79 to 1.03, geometric mean 0.93, because the test runs dominate it. Peak memory does not move.

---
Checked against the newest releases on 2026-12-10: `rules_flutter-v0.50.0` changes none of the source files named above (the patch's `README.md` hunk may need a rebase there) (it re-lists a Flutter 3.44 patch version), `rules_dart-v0.44.0` is the newest rules_dart release, and `main` has no rules_dart change since it.

<details>
<summary>repro/run.sh</summary>

````bash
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
````

</details>

<details>
<summary>The patch (0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch)</summary>

````diff
From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
From: Downstream Contributor <noreply@example.invalid>
Date: Wed, 9 Dec 2026 18:52:19 +0200
Subject: [PATCH] perf(test): bundle one asset tree for the tests that hold
 nothing of their own

Every `flutter_test` bundled its own `flutter_assets/` tree, one
`FlutterAssets` action per test. A test without a `pubspec` bundles a
synthesized project that names no asset and depends on no package, so the
tool writes the framework's shaders, empty asset and font manifests, and a
`NOTICES` from the licences of the test's closure: the same bytes for most
tests. In a 343-test Flutter repository the 343 actions wrote 2 distinct
trees (differing by one licence name), and each staged 800 to 1,000 inputs
and compiled the framework shaders again.

`flutter_test_assets` bundles that tree once, for the tester in debug mode,
from its own `deps` and `pub_packages`. The new label flag
`//flutter:test_assets` names one; a `flutter_test` whose tree would hold
nothing of its own (no `pubspec`, `pubspec_srcs` or `asset_transformers`, no
`build_name` or `build_number`, no native-assets manifest) then runs with it
and registers no `FlutterAssets` action. Any other test bundles its own, as
before. By default the flag names `//flutter/private:no_test_assets`, so
nothing changes unless a repository sets it.

A test that uses the shared tree sees the shared target's `NOTICES`, not its
closure's; the README says so.

Tests: `//flutter/tests:test_assets_flag_test` (a pubspec-less test runs with
the shared tree and registers no bundle; a test whose pubspec names an asset
keeps its own bundle under the flag; without the flag a test bundles its own;
`flutter_test_assets` registers one bundle and provides its tree).

Changelog: `flutter_test_assets` with `//flutter:test_assets` shares one asset tree across tests
---
 rules_flutter/README.md                       |  24 ++-
 rules_flutter/flutter/BUILD.bazel             |  13 ++
 rules_flutter/flutter/defs.bzl                |   5 +
 rules_flutter/flutter/private/BUILD.bazel     |  20 +++
 .../flutter/private/flutter_test.bzl          |  27 +++-
 .../flutter/private/flutter_test_assets.bzl   |  76 +++++++++
 rules_flutter/flutter/tests/BUILD.bazel       |   3 +
 .../tests/test_assets_fixture/BUILD.bazel     |   9 ++
 .../test_assets_fixture/assets/greeting.txt   |   1 +
 .../tests/test_assets_fixture/pubspec.yaml    |   5 +
 .../flutter/tests/test_assets_flag_test.bzl   | 148 ++++++++++++++++++
 11 files changed, 329 insertions(+), 2 deletions(-)
 create mode 100644 rules_flutter/flutter/private/flutter_test_assets.bzl
 create mode 100644 rules_flutter/flutter/tests/test_assets_fixture/BUILD.bazel
 create mode 100644 rules_flutter/flutter/tests/test_assets_fixture/assets/greeting.txt
 create mode 100644 rules_flutter/flutter/tests/test_assets_fixture/pubspec.yaml
 create mode 100644 rules_flutter/flutter/tests/test_assets_flag_test.bzl

diff --git a/rules_flutter/README.md b/rules_flutter/README.md
index 9e4f96ec..2f82eec3 100644
--- a/rules_flutter/README.md
+++ b/rules_flutter/README.md
@@ -1752,6 +1752,28 @@ Each library in a `flutter_test` closure is compiled once into its own outline k
 
 A test action re-runs only when its cache key changes. The key is the test kernel plus the `flutter_assets/` tree plus the runner binary plus the test env: editing a library that no test links, touching an asset no test bundles, or changing an unrelated target leaves a passing test cached.
 
+#### One asset tree for many tests: `flutter_test_assets`
+
+Each `flutter_test` bundles its own `flutter_assets/` tree: one `FlutterAssets` action per test. A test without a `pubspec` bundles a synthesized project that names no asset and depends on no package, so its tree is the framework's shaders, empty asset and font manifests, and `NOTICES` from the licences of its closure's packages: the same files for most tests of a repository. `flutter_test_assets` bundles that tree once, and `--@rules_flutter//flutter:test_assets` hands it to every test that would bundle nothing of its own:
+
+```starlark
+# BUILD.bazel
+load("@rules_flutter//flutter:defs.bzl", "flutter_test_assets")
+
+flutter_test_assets(
+    name = "test_assets",
+    testonly = True,
+    deps = ["@pub_deps//:flutter_test"],  # whose licences `NOTICES` holds, besides `pub_packages`
+)
+```
+
+```
+# .bazelrc
+common --@rules_flutter//flutter:test_assets=//:test_assets
+```
+
+A test keeps its own bundle when it names a `pubspec`, `pubspec_srcs` or `asset_transformers`, sets `build_name` or `build_number`, or bundles a native-assets manifest. Such a test's tree holds something of its own. Every other test runs with the shared tree, so its `NOTICES` lists the licences of the shared target's packages rather than of its own closure. By default the flag names no tree and every test bundles its own.
+
 #### flutter_prebuilt_test
 
 Runs an already built test kernel under the same `flutter_tester` runtime — the same runner, protocol, env contract, JUnit XML and golden handling as `flutter_test` — without compiling anything itself. Use it when your own pipeline builds the kernel: split a large suite so one kernel build feeds many test shards, or reuse one kernel across targets whose test env differs. A `flutter_test` exposes exactly what it needs as output groups:
@@ -1776,7 +1798,7 @@ flutter_prebuilt_test(
 )
 ```
 
-`test_kernel` is the test `.dill`, `test_base_kernel` the base dill it links against at run time (empty for whole-program kernels), `test_assets` its `flutter_assets/` tree, and `test_library_tags` the entrypoint's `@Tags` as a `{"tags": [...]}` JSON file, for `flutter_prebuilt_test`'s `library_tags`. The assets tree comes from a `flutter_test`'s `test_assets` group, bundled for the `tester` platform from the test's `pubspec` as `flutter test` bundles it; rules_flutter has no separate rule that builds one.
+`test_kernel` is the test `.dill`, `test_base_kernel` the base dill it links against at run time (empty for whole-program kernels), `test_assets` its `flutter_assets/` tree, and `test_library_tags` the entrypoint's `@Tags` as a `{"tags": [...]}` JSON file, for `flutter_prebuilt_test`'s `library_tags`. The assets tree comes from a `flutter_test`'s `test_assets` group, bundled for the `tester` platform from the test's `pubspec` as `flutter test` bundles it; `flutter_test_assets` builds one on its own (see above).
 
 To compile the kernel yourself, write the bootstrap with `flutter_test_bootstrap` from `@rules_flutter//flutter:utils.bzl` (merging `FLUTTER_TEST_BOOTSTRAP_ATTRS` into your rule's attrs for the golden block) and compile it as the entry point with `flutter_kernel_compile_action` (passing the bootstrap as `main`); then run the resulting dill under `flutter_prebuilt_test`. Extract the suite's `@Tags` with the public `//flutter/private/tools:extract_library_tags` tool and feed the JSON to `library_tags`, or the suite runs without its root-group tags. A kernel compiled from any other entry point does not dial the harness back and fails to connect. `e2e/hello_world/custom_test_kernel.bzl` is this pipeline as a running target, over the same suites its `flutter_test` twins run. For the modular variant — one entry-module compile against the dependency outlines plus a link, so body-only edits never recompile the whole program — use `flutter_modular_test_kernel` instead; `e2e/hello_world/custom_modular_test_kernel.bzl` is that pipeline as a running target, in both link modes. By default the link is complete (`use_base_dill = False`): every reachable module lands in the kernel and it runs under `flutter_prebuilt_test` with no `base_dill` — `:widget_modular_prebuilt_test` is that green run. With `use_base_dill = True` the kernel delta-links against the shared `flutter_test` base dill instead and the returned base dill must reach `flutter_prebuilt_test`'s `base_dill`: the delta is incomplete without it and `flutter_tester` aborts before connecting when it is missing — `:widget_modular_based_prebuilt_test` is that green run, fed from the kernel's `test_base_kernel` group.
 
diff --git a/rules_flutter/flutter/BUILD.bazel b/rules_flutter/flutter/BUILD.bazel
index 2800eddc..d0cc1773 100644
--- a/rules_flutter/flutter/BUILD.bazel
+++ b/rules_flutter/flutter/BUILD.bazel
@@ -73,6 +73,18 @@ bool_flag(
     visibility = ["//visibility:public"],
 )
 
+# The `flutter_assets/` tree every `flutter_test` that would bundle nothing of
+# its own (no `pubspec`, `pubspec_srcs`, `asset_transformers` or native-assets
+# manifest) runs with instead of bundling one per test: a `flutter_test_assets`
+# target. By default each test bundles its own:
+#
+#   bazel test //... --@rules_flutter//flutter:test_assets=//:test_assets
+label_flag(
+    name = "test_assets",
+    build_setting_default = "//flutter/private:no_test_assets",
+    visibility = ["//visibility:public"],
+)
+
 # Extra Dart environment defines folded into every Dart compile after any
 # target-level `defines`. Repeatable:
 #   bazel build //app --@rules_flutter//flutter:extra_dart_defines=FOO=bar
@@ -142,6 +154,7 @@ bzl_library(
         "//flutter/private:flutter_plugin",
         "//flutter/private:flutter_prebuilt_test",
         "//flutter/private:flutter_test",
+        "//flutter/private:flutter_test_assets",
         "@flutter_projects//:index",
     ],
 )
diff --git a/rules_flutter/flutter/defs.bzl b/rules_flutter/flutter/defs.bzl
index 364824e5..8272a25a 100644
--- a/rules_flutter/flutter/defs.bzl
+++ b/rules_flutter/flutter/defs.bzl
@@ -20,6 +20,9 @@ rules that compile Dart code, bundle assets, and run tests.
 - `flutter_prebuilt_test`: Runs an already built test kernel under the same
     flutter_tester runtime, for custom compile pipelines that feed it a
     `flutter_test`'s output groups or their own kernel.
+- `flutter_test_assets`: One `flutter_assets/` tree for the `flutter_test`
+    targets that bundle nothing of their own, named by
+    `--@rules_flutter//flutter:test_assets`, instead of one bundle per test.
 - `flutter_integration_test`: Runs end-to-end Flutter integration tests inside
     a real platform app (e.g. `platform = "web"` in headless Chrome).
 
@@ -60,6 +63,7 @@ load("//flutter/private:flutter_native_library.bzl", _flutter_native_library = "
 load("//flutter/private:flutter_plugin.bzl", _flutter_plugin = "flutter_plugin")
 load("//flutter/private:flutter_prebuilt_test.bzl", _flutter_prebuilt_test = "flutter_prebuilt_test")
 load("//flutter/private:flutter_test.bzl", _flutter_test = "flutter_test")
+load("//flutter/private:flutter_test_assets.bzl", _flutter_test_assets = "flutter_test_assets")
 
 visibility("public")
 
@@ -147,6 +151,7 @@ def flutter_library(name, **kwargs):
 flutter_native_library = _flutter_native_library
 flutter_plugin = _flutter_plugin
 flutter_prebuilt_test = _flutter_prebuilt_test
+flutter_test_assets = _flutter_test_assets
 flutter_pub_packages = _flutter_pub_packages
 
 def flutter_test(name, **kwargs):
diff --git a/rules_flutter/flutter/private/BUILD.bazel b/rules_flutter/flutter/private/BUILD.bazel
index 80f0d792..51894e0f 100644
--- a/rules_flutter/flutter/private/BUILD.bazel
+++ b/rules_flutter/flutter/private/BUILD.bazel
@@ -1,6 +1,7 @@
 load("@bazel_skylib//:bzl_library.bzl", "bzl_library")
 load("@bazel_skylib//rules:common_settings.bzl", "bool_flag")
 load(":flutter_apple_plugin_library.bzl", "apple_engine_framework_targets")
+load(":flutter_test_assets.bzl", "no_test_assets")
 
 # The arm64 simulator platform add-to-app xcframeworks build their simulator
 # slice from. The public `//flutter/platforms` set predates Apple silicon
@@ -26,6 +27,13 @@ bool_flag(
     visibility = ["//visibility:public"],
 )
 
+# The default of `//flutter:test_assets`: no shared tree, so every
+# `flutter_test` bundles its own.
+no_test_assets(
+    name = "no_test_assets",
+    visibility = ["//flutter:__pkg__"],
+)
+
 # Compilation mode config_settings for select() in macros.
 # compilation_mode is preserved across platform transitions (e.g. iOS).
 config_setting(
@@ -1328,6 +1336,7 @@ bzl_library(
         ":flutter_compile",
         ":flutter_defines_files",
         ":flutter_kernel_module",
+        ":flutter_test_assets",
         ":flutter_test_common",
         ":layering_check",
         ":platform_constraints",
@@ -1337,6 +1346,17 @@ bzl_library(
     ],
 )
 
+bzl_library(
+    name = "flutter_test_assets",
+    srcs = ["flutter_test_assets.bzl"],
+    visibility = ["//visibility:public"],
+    deps = [
+        ":common",
+        ":flutter_bundle",
+        "@rules_dart//dart:providers",
+    ],
+)
+
 bzl_library(
     name = "layering_check",
     srcs = ["layering_check.bzl"],
diff --git a/rules_flutter/flutter/private/flutter_test.bzl b/rules_flutter/flutter/private/flutter_test.bzl
index 9f820871..2d7b60ab 100644
--- a/rules_flutter/flutter/private/flutter_test.bzl
+++ b/rules_flutter/flutter/private/flutter_test.bzl
@@ -86,6 +86,7 @@ load(
     "flutter_kernel_module_aspect",
     "flutter_module_tools",
 )
+load("//flutter/private:flutter_test_assets.bzl", "FlutterTestAssetsInfo")
 load(
     "//flutter/private:flutter_test_common.bzl",
     _can_bootstrap = "can_bootstrap",
@@ -224,12 +225,30 @@ def _flutter_test_kernel(ctx, flutter_sdk_info, sources, native_assets):
         base_dill = base_dill,
     )
 
+def _owns_bundle_inputs(ctx, native_assets_manifest):
+    # Whether the test's tree holds something of its own: what its pubspec
+    # names, a transformer's output, its version, its code assets' manifest.
+    # Without any of these it bundles a synthesized project's pubspec, which
+    # names no asset and no dependency, so another such tree serves as well.
+    return bool(
+        ctx.file.pubspec or ctx.files.pubspec_srcs or ctx.attr.asset_transformers or
+        ctx.attr.build_name or ctx.attr.build_number or native_assets_manifest,
+    )
+
 def _flutter_test_assets(ctx, flutter_sdk_info, native_assets):
     # The test's `flutter_assets/`, as `flutter test` builds it: what the
     # pubspec names, for flutter_tester (its shaders compiled for it, SkSL for
     # Skia and Vulkan for Impeller). A debug bundle never reads the kernel. The
     # code assets' manifest goes beside it, where flutter_tester looks for it,
     # on a line whose tester does (`test_bundle_native_assets_manifest`).
+    native_assets_manifest = native_assets.manifest if native_assets.any and flutter_sdk_info.line.test_bundle_native_assets_manifest else None
+
+    # The tree `--@rules_flutter//flutter:test_assets` names, built once
+    # (`flutter_test_assets`), for a test whose own tree would hold nothing
+    # of its own.
+    shared = ctx.attr._test_assets[FlutterTestAssetsInfo].assets_dir
+    if shared != None and not _owns_bundle_inputs(ctx, native_assets_manifest):
+        return shared
     flutter_assets = declare_flutter_assets_dir(ctx)
     flutter_bundle(
         ctx,
@@ -237,7 +256,7 @@ def _flutter_test_assets(ctx, flutter_sdk_info, native_assets):
         flutter_assets,
         target_platform = "tester",
         mode = "debug",
-        native_assets_manifest = native_assets.manifest if native_assets.any and flutter_sdk_info.line.test_bundle_native_assets_manifest else None,
+        native_assets_manifest = native_assets_manifest,
     )
     return flutter_assets
 
@@ -517,6 +536,12 @@ _TEST_ATTRS.update(FLUTTER_CODE_ASSETS_ATTRS)
 _TEST_ATTRS.update(MODULAR_KERNEL_ATTRS)
 _TEST_ATTRS.update(LAYERING_CHECK_ATTRS)
 _TEST_ATTRS["_library_tags_tool"] = LIBRARY_TAGS_TOOL_ATTR
+_TEST_ATTRS["_test_assets"] = attr.label(
+    doc = "The shared `flutter_assets/` tree, `//flutter:test_assets`: a `flutter_test_assets` " +
+          "target, used instead of the test's own bundle when that would hold nothing of its own.",
+    default = Label("//flutter:test_assets"),
+    providers = [FlutterTestAssetsInfo],
+)
 _TEST_ATTRS["_tool"] = attr.label(
     doc = "The test runner binary that hosts the `package:test` protocol " +
           "and drives `flutter_tester`, built for the exec configuration.",
diff --git a/rules_flutter/flutter/private/flutter_test_assets.bzl b/rules_flutter/flutter/private/flutter_test_assets.bzl
new file mode 100644
index 00000000..6ee99810
--- /dev/null
+++ b/rules_flutter/flutter/private/flutter_test_assets.bzl
@@ -0,0 +1,76 @@
+"""One `flutter_assets/` tree that many `flutter_test` targets run with.
+
+Each `flutter_test` bundles its own assets: one `FlutterAssets` action per
+test. A test with no `pubspec` of its own bundles a synthesized project's
+pubspec, which names no asset and depends on no package, so its tree holds
+the same files whatever the test (the framework's shaders, empty asset and
+font manifests, and `NOTICES` from the licences of the packages of its
+closure). `flutter_test_assets` builds that tree once, and the
+`//flutter:test_assets` flag hands it to every test that would otherwise
+bundle a pubspec-less tree of its own:
+
+```starlark
+# BUILD.bazel
+flutter_test_assets(
+    name = "test_assets",
+    deps = ["@pub_deps//:flutter_test"],
+)
+```
+
+```
+# .bazelrc
+common --@rules_flutter//flutter:test_assets=//:test_assets
+```
+
+A test keeps its own bundle when it names a `pubspec`, `pubspec_srcs` or
+`asset_transformers`, sets `build_name` or `build_number`, or bundles a
+native-assets manifest: its tree then holds something of its own.
+"""
+
+load("@rules_dart//dart:providers.bzl", "DartInfo")
+load("//flutter/private:common.bzl", "declare_flutter_assets_dir")
+load("//flutter/private:flutter_bundle.bzl", "BUNDLE_ATTRS", "flutter_bundle")
+
+visibility(["//flutter/..."])
+
+FlutterTestAssetsInfo = provider(
+    doc = "A `flutter_assets/` tree for `flutter_test` targets to run with, the value of `//flutter:test_assets`.",
+    fields = {
+        "assets_dir": "File or None: the tree artifact; None (the flag's default) means every test bundles its own.",
+    },
+)
+
+def _flutter_test_assets_impl(ctx):
+    flutter_sdk_info = ctx.toolchains["@rules_flutter//flutter:toolchain_type"].flutter_sdk_info
+    assets_dir = declare_flutter_assets_dir(ctx)
+
+    # What `flutter_test` bundles for itself: the tester's tree in debug mode.
+    flutter_bundle(ctx, flutter_sdk_info, assets_dir, target_platform = "tester", mode = "debug")
+    return [
+        DefaultInfo(files = depset([assets_dir])),
+        FlutterTestAssetsInfo(assets_dir = assets_dir),
+    ]
+
+flutter_test_assets = rule(
+    implementation = _flutter_test_assets_impl,
+    attrs = {
+        "deps": attr.label_list(
+            doc = "The packages whose licences `NOTICES` holds, besides `pub_packages`: what the tests' own closures would add.",
+            providers = [DartInfo],
+        ),
+        "package_name": attr.string(
+            doc = "The name of the synthesized project, when there is no `pubspec`; by default the target's name.",
+        ),
+    } | BUNDLE_ATTRS,
+    toolchains = ["@rules_flutter//flutter:toolchain_type"],
+    doc = "Bundles one `flutter_assets/` tree for `flutter_test` targets, as a test bundles its own; " +
+          "`--@rules_flutter//flutter:test_assets` names it.",
+)
+
+def _no_test_assets_impl(_ctx):
+    return [FlutterTestAssetsInfo(assets_dir = None)]
+
+no_test_assets = rule(
+    implementation = _no_test_assets_impl,
+    doc = "The default of `//flutter:test_assets`: no shared tree, every test bundles its own.",
+)
diff --git a/rules_flutter/flutter/tests/BUILD.bazel b/rules_flutter/flutter/tests/BUILD.bazel
index f166c546..6af2ede8 100644
--- a/rules_flutter/flutter/tests/BUILD.bazel
+++ b/rules_flutter/flutter/tests/BUILD.bazel
@@ -95,6 +95,7 @@ load(":swiftpm_package_test.bzl", "swiftpm_package_test_suite")
 load(":swiftpm_plugin_local_test.bzl", "swiftpm_plugin_local_test_suite")
 load(":swiftpm_resolved_test.bzl", "swiftpm_resolved_test_suite")
 load(":swiftpm_translate_test.bzl", "swiftpm_translate_test_suite")
+load(":test_assets_flag_test.bzl", "test_assets_flag_test_suite")
 load(":toolchain_selection_test.bzl", "toolchain_selection_test_suite")
 load(":toolchain_test.bzl", "toolchain_test_suite")
 load(":toolchains_repo_test.bzl", "toolchains_repo_test_suite")
@@ -228,6 +229,8 @@ flutter_plugin_test_suite(name = "flutter_plugin_test")
 
 flutter_prebuilt_test_suite(name = "flutter_prebuilt_test")
 
+test_assets_flag_test_suite(name = "test_assets_flag_test")
+
 flutter_pub_apple_test_suite(name = "flutter_pub_apple_test")
 
 flutter_pub_apple_pods_test_suite(name = "flutter_pub_apple_pods_test")
diff --git a/rules_flutter/flutter/tests/test_assets_fixture/BUILD.bazel b/rules_flutter/flutter/tests/test_assets_fixture/BUILD.bazel
new file mode 100644
index 00000000..27ecff0a
--- /dev/null
+++ b/rules_flutter/flutter/tests/test_assets_fixture/BUILD.bazel
@@ -0,0 +1,9 @@
+# A project whose pubspec names an asset, for `//flutter/tests:test_assets_flag_test`: a test
+# with this pubspec has a tree of its own, which `//flutter:test_assets` must not replace.
+exports_files(
+    [
+        "assets/greeting.txt",
+        "pubspec.yaml",
+    ],
+    visibility = ["//flutter/tests:__pkg__"],
+)
diff --git a/rules_flutter/flutter/tests/test_assets_fixture/assets/greeting.txt b/rules_flutter/flutter/tests/test_assets_fixture/assets/greeting.txt
new file mode 100644
index 00000000..ce013625
--- /dev/null
+++ b/rules_flutter/flutter/tests/test_assets_fixture/assets/greeting.txt
@@ -0,0 +1 @@
+hello
diff --git a/rules_flutter/flutter/tests/test_assets_fixture/pubspec.yaml b/rules_flutter/flutter/tests/test_assets_fixture/pubspec.yaml
new file mode 100644
index 00000000..2ca9d699
--- /dev/null
+++ b/rules_flutter/flutter/tests/test_assets_fixture/pubspec.yaml
@@ -0,0 +1,5 @@
+name: test_assets_fixture
+
+flutter:
+  assets:
+    - assets/greeting.txt
diff --git a/rules_flutter/flutter/tests/test_assets_flag_test.bzl b/rules_flutter/flutter/tests/test_assets_flag_test.bzl
new file mode 100644
index 00000000..0c4482c8
--- /dev/null
+++ b/rules_flutter/flutter/tests/test_assets_flag_test.bzl
@@ -0,0 +1,148 @@
+"""Analysis tests for `flutter_test_assets` and `//flutter:test_assets`.
+
+With the flag naming a `flutter_test_assets` target, a `flutter_test` that
+would bundle nothing of its own runs with that one tree and registers no
+`FlutterAssets` action. A test whose tree holds something of its own (here a
+pubspec naming an asset) still bundles its own, flag or not. Without the flag
+every test bundles its own, as before.
+"""
+
+load("@bazel_skylib//lib:unittest.bzl", "analysistest", "asserts")
+load("//flutter:defs.bzl", "flutter_test", "flutter_test_assets")
+load("//flutter/private:common.bzl", "HOST_COMPATIBLE")
+
+visibility(["//flutter/tests/..."])
+
+_PACKAGE = "inputs_fixture"
+_MAIN = "lib/language_version_main.dart"
+_DEPS = ["//flutter/tests/flutter_test_analyze_fixture/fake_test_api"]
+_SHARED = "_test_assets_shared"
+_FLAG = {str(Label("//flutter:test_assets")): str(Label("//flutter/tests:" + _SHARED))}
+
+def _bundles(env):
+    return [a for a in analysistest.target_actions(env) if a.mnemonic == "FlutterAssets"]
+
+def _assets_tree(env):
+    trees = analysistest.target_under_test(env)[OutputGroupInfo].test_assets.to_list()
+    asserts.equals(env, 1, len(trees), "expected one test_assets tree")
+    return trees[0] if trees else None
+
+def _env_assets(env):
+    return analysistest.target_under_test(env)[RunEnvironmentInfo].environment.get("FLUTTER_TEST_ASSETS", "")
+
+def _shared_tree_test_impl(ctx):
+    """A pubspec-less test runs with the flag's tree and bundles none of its own."""
+    env = analysistest.begin(ctx)
+    asserts.equals(env, [], [a.mnemonic for a in _bundles(env)], "a test the shared tree serves must register no FlutterAssets")
+    tree = _assets_tree(env)
+    if tree:
+        asserts.equals(env, _SHARED + "_flutter_assets", tree.basename, "the test must run with the shared tree")
+        asserts.true(env, _env_assets(env).endswith(_SHARED + "_flutter_assets"), "FLUTTER_TEST_ASSETS must name the shared tree")
+        runfiles = [f.path for f in analysistest.target_under_test(env)[DefaultInfo].default_runfiles.files.to_list()]
+        asserts.true(env, tree.path in runfiles, "the shared tree must be in the test's runfiles")
+    return analysistest.end(env)
+
+def _own_tree_test_impl(ctx):
+    """A test whose pubspec names an asset bundles its own tree, flag or not."""
+    env = analysistest.begin(ctx)
+    bundles = _bundles(env)
+    asserts.equals(env, 1, len(bundles), "a test with a tree of its own must bundle it")
+    tree = _assets_tree(env)
+    if tree and bundles:
+        asserts.equals(env, ctx.attr.expected_tree, tree.basename, "the test must run with its own tree")
+        asserts.true(env, tree in bundles[0].outputs.to_list(), "its own FlutterAssets must write the tree it runs with")
+        inputs = [f.basename for f in bundles[0].inputs.to_list()]
+        asserts.true(env, "greeting.txt" in inputs, "its own bundle must read the asset its pubspec names")
+    return analysistest.end(env)
+
+def _default_test_impl(ctx):
+    """Without the flag a pubspec-less test bundles its own tree, as before."""
+    env = analysistest.begin(ctx)
+    asserts.equals(env, 1, len(_bundles(env)), "without the flag a test must bundle its own tree")
+    tree = _assets_tree(env)
+    if tree:
+        asserts.equals(env, ctx.attr.expected_tree, tree.basename, "the test must run with its own tree")
+    return analysistest.end(env)
+
+def _shared_rule_test_impl(ctx):
+    """`flutter_test_assets` registers one bundle, which writes the tree it provides."""
+    env = analysistest.begin(ctx)
+    bundles = _bundles(env)
+    asserts.equals(env, 1, len(bundles), "flutter_test_assets must register one FlutterAssets")
+    if bundles:
+        outputs = [f.basename for f in bundles[0].outputs.to_list()]
+        asserts.equals(env, [_SHARED + "_flutter_assets"], outputs, "the bundle writes the shared tree")
+        files = [f.basename for f in analysistest.target_under_test(env)[DefaultInfo].files.to_list()]
+        asserts.equals(env, [_SHARED + "_flutter_assets"], files, "the target provides the tree")
+    return analysistest.end(env)
+
+_shared_tree_test = analysistest.make(_shared_tree_test_impl, config_settings = _FLAG)
+_own_tree_test = analysistest.make(
+    _own_tree_test_impl,
+    attrs = {"expected_tree": attr.string()},
+    config_settings = _FLAG,
+)
+_default_test = analysistest.make(_default_test_impl, attrs = {"expected_tree": attr.string()})
+_shared_rule_test = analysistest.make(_shared_rule_test_impl)
+
+def test_assets_flag_test_suite(name):
+    """Fixtures and tests for the shared test asset tree.
+
+    Args:
+        name: The test suite name.
+    """
+    flutter_test_assets(
+        name = _SHARED,
+        testonly = True,
+        tags = ["manual"],
+        deps = _DEPS,
+    )
+    flutter_test(
+        name = "_test_assets_plain",
+        package_name = _PACKAGE,
+        main = _MAIN,
+        tags = ["manual"],
+        deps = _DEPS,
+    )
+    flutter_test(
+        name = "_test_assets_own_pubspec",
+        package_name = _PACKAGE,
+        main = _MAIN,
+        pubspec = "//flutter/tests/test_assets_fixture:pubspec.yaml",
+        pubspec_srcs = ["//flutter/tests/test_assets_fixture:assets/greeting.txt"],
+        tags = ["manual"],
+        deps = _DEPS,
+    )
+
+    _shared_tree_test(
+        name = name + "_shared_tree",
+        target_under_test = ":_test_assets_plain",
+        target_compatible_with = HOST_COMPATIBLE,
+    )
+    _own_tree_test(
+        name = name + "_own_tree",
+        target_under_test = ":_test_assets_own_pubspec",
+        expected_tree = "_test_assets_own_pubspec_flutter_assets",
+        target_compatible_with = HOST_COMPATIBLE,
+    )
+    _default_test(
+        name = name + "_default",
+        target_under_test = ":_test_assets_plain",
+        expected_tree = "_test_assets_plain_flutter_assets",
+        target_compatible_with = HOST_COMPATIBLE,
+    )
+    _shared_rule_test(
+        name = name + "_shared_rule",
+        target_under_test = ":" + _SHARED,
+        target_compatible_with = HOST_COMPATIBLE,
+    )
+
+    native.test_suite(
+        name = name,
+        tests = [
+            ":" + name + "_shared_tree",
+            ":" + name + "_own_tree",
+            ":" + name + "_default",
+            ":" + name + "_shared_rule",
+        ],
+    )
-- 
2.50.1 (Apple Git-155)
````

</details>