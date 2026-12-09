# Every `flutter_test` bundles its own `flutter_assets/`, the same bytes for each test without a pubspec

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

On macOS arm64 it adds the two settings of the separate macOS issue (`dart.toolchain(dart_version = "3.13.5")`, `--repo_env=RULES_DART_TOOLS=source`); `U0006=1` leaves them out.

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
| one image edit in a package 219 tests reach | `FlutterAssets` re-runs | as many as there are distinct trees | 219 (and 174 test runs), with byte-identical trees |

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

A pull request with the change and its tests accompanies this issue.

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
- **On a downstream consumer** (144 packages, 343 Flutter and 157 Dart tests; counts only, no disk cache):

  | Build | Spawns before | Spawns after | `FlutterAssets` before → after |
  |---|---|---|---|
  | clean `bazel test //...` | 3,878 | 3,536 | 343 → 1 |
  | a body edit in a leaf library | 50 | 50 | 0 → 0 |
  | a body edit in a core library | 660 | 660 | 0 → 0 |
  | one image edit in a fixture package | 393 | 174 | 219 → 0 |

  The same 5,592 JUnit cases in 500 targets, all passing, before and after. Tests that read an edited image still re-run.
- **Timed, same machine, interleaved:** <!-- TIMED A/B PLACEHOLDER: the maintainer of this draft fills in the paired wall-clock results (clean `bazel test //...` and the image edit, with and without the flag; two body edits as controls) before filing. -->
