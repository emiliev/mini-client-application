# U-0007 evidence

## Standalone repro (`repro/run.sh`, `rules_dart-v0.44.0` / `rules_flutter-v0.49.0`, Bazel 9.3.0, macOS arm64)

Before:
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

After (`PATCH=…/0001-perf-test-bundle-one-asset-tree-for-the-tests-that-h.patch`):
```
== FlutterAssets actions in the graph of the tests of the first k packages (aquery)
  tests=1  FlutterAssets=1
  tests=2  FlutterAssets=1
  tests=4  FlutterAssets=1
  tests=8  FlutterAssets=1
== bazel test //... (clean first, exec log, no disk cache)
  executed FlutterAssets spawns: 1
  asset trees the 8 tests ran with: 1, distinct contents: 1
Executed 8 out of 8 tests: 8 tests pass.
```

## A consumer: 144 packages, 343 Flutter tests and 157 Dart tests
Counts only (a shared machine), no disk cache, one variant per edit.

| Build | Spawns before | Spawns after | `FlutterAssets` before → after |
|---|---|---|---|
| clean `bazel test //...` | 3,878 | 3,536 | 343 → 1 |
| a body edit in a leaf library (20 tests) | 50 | 50 | 0 → 0 |
| a body edit in a core library (323 tests) | 660 | 660 | 0 → 0 |
| one image edit in a fixture package (174 tests read it) | 393 | 174 | 219 → 0 |

- **Before:** the 343 trees had 2 distinct contents, which differed only by one name in `NOTICES.Z`. Each action had 814 to 1,004 inputs.
- **After:** one tree, byte-identical to one of the two.
- **The same tests run, with the same results:** 5,592 JUnit cases in 500 targets, identical before and after, all passing.
- **Tests that read an edited image still re-run** (174 of 174).

## Fork tests
- `//flutter/tests:test_assets_flag_test` (4 new analysis tests) and `//flutter/tests:flutter_prebuilt_test` pass.
- `//flutter/tests:all`: 1,244 pass, 21 skipped.
- These were run on macOS with Dart 3.13.5 and `RULES_DART_TOOLS=source` set in the fork's root module for the run only (the separate macOS `dartaotruntime` issue).

## Not yet measured
A same-machine timed A/B.
