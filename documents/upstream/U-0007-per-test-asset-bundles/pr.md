# PR draft for Mivr/ai_rules_dart (rules_flutter)

## Title

```
perf(test): bundle one asset tree for the tests that hold nothing of their own
```

## Commit message
The commit in [`patch/`](patch/) carries the message, its `Changelog:` trailer and a neutral author line.

## Body

> **What.** Every `flutter_test` bundles its own `flutter_assets/` (`_flutter_test_assets` → `flutter_bundle`). A test without a `pubspec` bundles a synthesized project that names no asset and depends on no package. So the tree is the framework's shaders, empty manifests and a `NOTICES` from its closure's licences: the same bytes for most tests. Because the action names its target and writes a per-target tree, no two tests can share it.
>
> - `flutter_test_assets` (new, `//flutter:defs.bzl`) bundles the tester's debug tree once, from its own `deps`, `pub_packages` and bundle attributes.
> - `//flutter:test_assets` (new label flag, default `//flutter/private:no_test_assets`: no tree) names one.
> - With the flag set, `flutter_test` uses the shared tree when its own would hold nothing of its own: no `pubspec`, `pubspec_srcs`, `asset_transformers`, `build_name`, `build_number` or native-assets manifest. It then registers no `FlutterAssets`. Any other test bundles its own.
> - README: a section on the rule and the flag, and that a test using the shared tree sees the shared target's `NOTICES`.
>
> **Why it is safe.**
> - The default changes nothing: a test sees the flag only when a repository sets it.
> - With the flag set, a test that could have a tree of its own keeps it.
> - The shared tree is in the test's runfiles, so editing what it bundles re-runs every test that uses it.
>
> **With the flag at its default**, a consumer builds the same outputs, runs the same spawns and caches the same tests as before. The one difference: each `flutter_test`'s `RepoMappingManifest` write action gets a new action key, while the `.repo_mapping` file it writes is byte-identical. The likely reason is the new implicit `_test_assets` attribute in every test's dependency closure. So the upgrade re-runs those internal writes once, and no test.
>
> **Tests.** `//flutter/tests:test_assets_flag_test` (new) has four analysis tests:
> - a pubspec-less test under the flag runs with the shared tree and registers no bundle;
> - a test whose pubspec names an asset keeps its own bundle, which reads that asset;
> - without the flag a test bundles its own;
> - the rule registers one bundle and provides its tree.
>
> `//flutter/tests:all` passes.
>
> **Measured downstream** (343 Flutter tests): `FlutterAssets` in a clean `bazel test //...` goes from 343 spawns to 1; an image edit from 219 re-bundles to 0. The JUnit case set is unchanged and every test passes.
>
> **Not in this PR.**
> - Choosing the shared tree automatically, which would need every test's package files flattened at analysis.
> - `FlutterExtractLibraryTags`: its input is each test's own entry file, and moving it into the runner would make a comment-only test edit re-run the test.
