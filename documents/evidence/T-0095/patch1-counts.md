# T-0095 patch 1: one asset tree for the tests that bundle nothing of their own (counts only)

- **Before:** `e48625ee` (T-0093's pins `rules_dart-v0.44.0` / `rules_flutter-v0.49.0` + `origin/main`), empty queue.
- **After:** `e50fccb3` (queue patch `ai_rules_flutter/0001`) plus the proposed repo-side wiring, applied in the private tree only:
  - a root `flutter_test_assets(name = "test_assets", testonly = True, deps = ["@pub_deps//:flutter_test", "@pub_deps//:mocktail"])`;
  - `common --@rules_flutter//flutter:test_assets=//:test_assets`.
- **Method:** each commit exported into a private tree, own output base, `--disk_cache=` (nothing cached), B3 flags (`test --build_tests_only --test_tag_filters=-ios_integration,-app //...`), JSON exec log. E01, E03 and E11 are one variant each (`tool/perf/edits.py apply`, build, revert, rebuild). A shared, loaded machine: no timing is a result. Raw counts: [`counts/`](counts/).

| Build | Before: spawns | After: spawns | `FlutterAssets` before → after | Tests run before → after |
|---|---|---|---|---|
| clean `test //...` | 3,878 | **3,536** (−342) | 343 → **1** | 500 → 500 |
| null build | 0 | 0 | | |
| E01 leaf body | 50 | 50 | 0 → 0 | 20 → 20 |
| E03 `mc_prelude` body | 660 | 660 | 0 → 0 | 323 → 323 |
| E11 asset (`mc_fixtures_media` image) | 393 | **174** (−219) | 219 → **0** | 174 → 174 |

- Every other mnemonic is unchanged in every row, in particular `FlutterExtractLibraryTags` (343) and `TestRunner`.
- Before: 2 distinct trees, 181 tests and 162 tests, which differ only in `NOTICES.Z`: the 162 also name `mocktail`. After: one tree, byte-identical to the 162 tests' tree (`AssetManifest.bin`, `FontManifest.json`, `NOTICES.Z`, the two shaders: same MD5s).

## Correctness
- **JUnit case set:** `junit_cases.py compare` gives 5,592 → 5,592 cases and 500 → 500 targets, identical, all pass. `cases.tsv` is byte-identical before and after.
- **Goldens:** no golden or other source file changes. A golden test compares against committed PNGs and writes none under `bazel test`.
- **What may differ, and why:** the 181 tests that did not reach `mocktail` now run with a `NOTICES.Z` that also names it. No test here reads `NOTICES`: there is no `LicenseRegistry`, `showLicensePage` or `NOTICES` in `app/`, `feature/` or `utility/`. The kernels, the asset manifests and the shaders are the same bytes as before.
- **Adversarial cases:**
  - *Two tests with different asset sets still get different bundles:* fork test `test_assets_flag_test_own_tree`. A test whose pubspec names an asset keeps its own `FlutterAssets` under the flag, and that bundle reads the asset.
  - *A test whose assets change re-runs:* E11 still re-runs all 174 tests that take the image as data. The shared tree is in every test's runfiles (fork test `test_assets_flag_test_shared_tree`), so a change to what it bundles re-runs every test that uses it.
  - *The default is unchanged:* with the patch and without the wiring, `aquery 'mnemonic("FlutterAssets|FlutterExtractLibraryTags", deps(tests(//...)))'` gives 343 and 343. Fork test `test_assets_flag_test_default` covers the same.
- **Fork tests** (in the fork, with the U-0006 settings applied locally only): `//flutter/tests:test_assets_flag_test` (4) and `//flutter/tests:flutter_prebuilt_test` (3) pass. `//flutter/tests:all`: 1,244 pass, 21 skipped, 0 failures.
- **Standalone repro** (`documents/upstream/U-0007-per-test-asset-bundles/repro/run.sh`, release tags):
  - before: 1/2/4/8 `FlutterAssets` actions for 1/2/4/8 tests; 8 executed; 8 trees with 1 distinct content; 8 of 8 tests pass;
  - after (`PATCH=`): 1 action at every N; 1 executed; 8 of 8 tests pass.

## For the timed A/B (TL)
- Clean `test //...` and E11, with and without the wiring, both on the patched queue. The patch is a no-op without the wiring.
- Expected: the clean build loses 342 spawns that each staged about 900 inputs and compiled 2 shaders (about 12 % of the summed spawn time before). E11 loses 219 such spawns.
- E01 and E03 are controls; they should not move.

## Re-count on the merge with `origin/main` `7b8921fb` (T-0093, T-0094 OPT 1b and OPT 2)
- **Tree:** the merge result `110be022`, with the queue patch and the wiring as committed. "Wiring off" is the same tree with the `--@rules_flutter//flutter:test_assets` line removed from `.bazelrc` in the private copy.
- **Method:** as above. Raw counts: `counts/m1wire-*.json`, `counts/m1nowire-*.json`.

| Build | Wiring off | Wiring on | `FlutterAssets` off → on | Tests run |
|---|---|---|---|---|
| clean `test //...` | 3,591 | **3,249** (−342) | 343 → **1** | 500 → 500, all pass |
| E11 asset | 235 | **16** (−219) | 219 → **0** | 16 → 16 |

- **What changed underneath:** OPT 1b removed the analyzer summaries (285 spawns), and OPT 2 narrowed the asset data, so E11 re-runs 16 tests, not 174.
- **What the patch removes:** the same 342 spawns from a clean build, and all 219 asset bundles from E11.
- **JUnit case set:** wiring on against wiring off, and against the first baseline (`e48625ee`): 5,592 cases in 500 targets, identical, all pass.
