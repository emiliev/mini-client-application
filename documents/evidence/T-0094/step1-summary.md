# T-0094 step 1: test-speed analysis on the current pins (counts only)

Tree: `origin/main` `8da1b00d`. No code has changed since `f35ec4eb`, the T-0091 merge (rules_dart 0.38.0, rules_flutter 0.42.0). Sources:
- the clean `test //...` (B3) execution log of the counts-only run `T0089-new-clean-counts`, on battery and a shared machine;
- `bazel query` on `8da1b00d`;
- the counts-only edit series `T0089-new-smoke-b` (E01 to E13) and `T0094-edits-b3-1` (E20 to E26, on a clone of `8da1b00d`), one variant each.

No timing here is a result. The spawn-time shares quoted are relative, from a shared machine, and only order the candidates.

Commands:
- `python3 -I tool/perf/test_anatomy.py <exec.json.gz> --app-log <B1 exec.json.gz>`
- `python3 -I tool/perf/blast_radius.py query|report`
- `python3 -I tool/perf/edit_baselines.py <query dir> <run dirs>`

Detail: [`step1-kernel-anatomy.md`](step1-kernel-anatomy.md), [`step1-blast-radius.md`](step1-blast-radius.md) (all 153 packages) with its `.json`, and [`step1-edit-matrix.md`](step1-edit-matrix.md).

## 1. Kernel anatomy of a clean `bazel test //...` (4,454 spawns)
| Group | Spawns | Share |
|---|---|---|
| Analysis aspect: `DartAnalyze` 500, `DartAnalyzerSummary` 281, SDK summaries 4, `DartFormat` 414 (`.bazelrc`: `test --output_groups=+dart_analyze,+dart_format`) | 1,199 | 27 % |
| Kernel compiles (`DartKernel`): library modules 291, test entry points 502 | 791 | 18 % |
| Import checks (500 tests, 176 libraries) | 676 | 15 % |
| Per test: `TestRunner` 500, `FlutterAssets` 343, `FlutterExtractLibraryTags` 343 | 1,186 | 27 % |
| Links (`DartKernelLink`): 500 tests, 2 base dills, 2 tool links | 504 | 11 % |
| Tools (module compiler, assets tool, test runners, built once each in the exec config) and genrules | 98 | 2 % |

**How a test gets its kernel.**
- **Flutter tests (343)** run in `darwin_arm64-fastbuild`. Libraries are `.flutter.kmod` modules, compiled once there and shared by every test. Each test has its own entry compile (`.flutter_entry.kmod`, 343 distinct) and its own link against one shared `flutter_base.dill`.
- **Pure-Dart tests (157)** run in the transitioned configuration `darwin_arm64-fastbuild-ST-5d9b44f4dbf9`, with plain `.kmod` modules, one entry compile and one link each, against a shared `base.dill`.
- **Per test**, Flutter tests run 5 actions and pure-Dart tests 3: entry, link, run, plus assets and library tags for Flutter. That is 2,186 spawns, 49 % of the build, before a single test assertion runs.

**Compiled more than once.**
- 23 first-party libraries (of 152) and 32 external ones (of 74) are compiled twice: once as a Flutter module for Flutter tests and once as a plain module in the pure-Dart tests' configuration. The reason in every case is "configuration and variant". That is 55 duplicate module compiles, small next to 791.
- The tools (module compiler, assets tool, the two test runners) are built once each.

**Identical work per test.**
- `FlutterExtractLibraryTags`: 343 actions, **1 distinct output**.
- `FlutterAssets`: 343 actions, **2 distinct outputs** (181 tests get one bundle, 162 the other; each is `AssetManifest.bin`, `FontManifest.json`, `NOTICES.Z` and the `ink_sparkle` shader).
- So 683 of the 686 actions recompute something already computed. By relative spawn time, `FlutterAssets` is the second-largest consumer after `TestRunner`, ahead of `DartAnalyze` and of all kernel compiles.

**What a link reads.**
- Every test link stages the same **16 Dart SDK files, 232 MiB** (the `dartdevc` and `kernel-service` snapshots, `dartvm`, …) as inputs.
- The modules it links are 4.8 MiB (Flutter tests) and 13.9 MiB (pure-Dart tests) median, 18 MiB at most; pure-Dart tests link 502 module files median.
- Across 500 links that is 116 GiB of declared input. It costs sandbox setup and input digests, and it widens every link's action key.

**App build against test build (X-17).** A `build --config=sim` of the app in the same output base compiles **all 167 of its libraries again** (136 first-party, 31 external), in `darwin_arm64-dbg` with the `app_debug` variant, with 0 identical outputs. Nothing is shared between the two, because both the configuration (`-c dbg` against fastbuild) and the variant differ.

## 2. Blast radius (153 packages with a library rule, 500 tests)
- **25 packages each re-run more than half of all tests; the median package reaches 21.**
- Share of all tests re-run per package: > 50 %: 25 packages; 20 to 50 %: 12; 5 to 20 %: 10; 1 to 5 %: 94; ≤ 1 %: 12.
- **The worst:** `mc_mocked_backend` 343 (every Flutter test), `mc_di` 342, `mc_media` 332, `mc_prelude` 331, `mc_monitoring` 327, `mc_storage` 326, `mc_api_errors` 323, `mc_config` 321.
- **Why:**
  - **`mc_test_utils`** is a direct dependency of 223 tests. It depends on 15 utilities (`mc_mocked_backend`, `mc_storage`, `mc_ds_theme`, `mc_formatters`, `mc_analytics`, …). A change in any of them reaches every test that uses the test utilities: `mc_formatters` reaches 248 tests, 227 of them only through `mc_test_utils`. `mc_analytics`, `mc_appearance` and `mc_feature_flags` show the same pattern.
  - **The fixture packages** sit on `mc_mocked_backend`; `mc_fixtures_identity` reaches 259 tests, 109 of them through `mc_test_steps`.
  - **`mc_test_steps`** (55 step files) is a direct dependency of all 109 BDD suites. Any one step re-runs all 109.
  - **Data dependencies:** 174 tests list `//utility/mc_fixtures_media:asset_files`, so an image change re-runs all 174. 225 tests list `//utility/mc_ds_theme:fonts`.
  - **Under the new rules, `pubspec.yaml` is a test input:** `mc_ds_tokens`'s pubspec reaches 308 tests. A package's `test/` files are its tests' data: one app `.feature` reaches all 15 app tests.
- **Files:**
  - every `mc_test_utils` file reaches 227 tests;
  - every step file reaches 109;
  - fixture sources reach 219 (median) to 259;
  - barrels reach 21 (median) to 343;
  - wiring files reach 17 (median) to 44 (`app_core`);
  - app test files reach 1, except the `.feature` (15).

## 3. Edit matrix on B3 (test actions re-run against the two baselines)
| Edit | Re-run | Floor | Ideal | Library compiles | Entry compiles | Links |
|---|---|---|---|---|---|---|
| E01 leaf body | 20 | 22 | 19 | 1 | 0 | 21 |
| E02 leaf API | 20 | 22 | 19 | 2 | 5 | 21 |
| E03 `mc_prelude` body | 323 | 331 | 323 | 1 | 0 | 331 |
| E04 `mc_prelude` API | 323 | 331 | 323 | 88 | 61 | 331 |
| E07 freezed field (regenerated) | 21 | 22 | 20 | 1 | 5 | 21 |
| E09 ARB string (regenerated) | 20 | 22 | 19 | 1 | 0 | 21 |
| E11 asset | 174 | 219 | n/a | 0 | 0 | 0 |
| E13 `.feature` (regenerated) | 7 | 7 | 1 | 0 | 1 | 1 |
| E20 `mc_paging` body | 168 | 171 | 167 | 1 | 0 | 170 |
| E21 `mc_paging` API | 168 | 171 | 167 | 41 | 16 | 170 |
| E22 fixture source (comment) | 1 | 259 | 250 | 1 | 0 | 0 |
| E23 test utility body | 216 | 227 | 216 | 1 | 0 | 227 |
| E24 one BDD step | 108 | 109 | 108 | 1 | 0 | 109 |
| E25 wiring body | 19 | 19 | 19 | 1 | 0 | 19 |
| E26 BUILD comment | 0 | 0 | 0 | 0 | 0 | 0 |

- **Floor** = the tests depending on the changed files, generated ones included. **Ideal** = the tests whose entry point imports them.
- **No measured re-run falls outside the floor**, so `tool/ci/affected_tests.sh` (the floor) is sound on all 15 edits.
- **The outline cut-off works:** every body edit (E01, E03, E09, E20, E23, E24, E25) recompiles exactly one library and no test entry point. API edits recompile the dependents that use the changed API, not all of them: E04 recompiles 88 libraries and 61 entries; the unused-inputs pruning keeps it below every dependent.
- **What the cut-off does not reach: the links.** Every test in the floor re-links (E03: 331 links for 323 runs). A link with an unchanged output then cuts off the run, which is why re-runs sit at the ideal.
- **What defeats it, in this tree:**
  - barrels: the ideal equals every importer of the barrel, as with E23 and E24, so the importers are the whole package's users;
  - `test/` files as data: E13 re-runs 7 tests where 1 can observe the change;
  - asset data on 174 tests;
  - the source lists of `architecture_test`: E01 re-runs 20, the ideal is 19.
  - A comment-only edit stops after the compile (E22: identical kernel, 0 links, 1 test).
- **So Bazel re-runs about what the import graph allows.** Fewer test runs must come from a smaller import graph (narrower test utilities, steps, fixtures, barrels) and from narrower data. Fewer actions per edit must come from the link and per-test steps.

## 4. Candidate optimisations (ranked by expected gain; none implemented)
| # | Candidate | Evidence (counts) | Expected gain | Risk | Side |
|---|---|---|---|---|---|
| 1 | Run the analysis aspect apart from `bazel test`: drop `test --output_groups=+dart_analyze,+dart_format` from the test command, and keep analysis in the lint gate (`build --config=lint`, which CI already runs) | 1,199 of 4,454 clean spawns (27 %); its relative spawn time is 3rd. API edits re-run analysis of dependents too (E04: 1,263 spawns for 323 tests) | about a quarter of a clean test build's spawns; less CPU and memory (the analyzer class is 1.0 to 1.2 GiB at the peak, F-0089) | low: analysis still gates in CI; developers run lint separately. A `.bazelrc` change | repo |
| 2 | One asset bundle per distinct asset set, not per test (`FlutterAssets`), and one `FlutterExtractLibraryTags` per configuration | 343 + 343 actions, 2 + 1 distinct outputs; `FlutterAssets` is 2nd in relative spawn time | 684 spawns per clean build; also on every asset or pubspec edit | medium: a rules change; a local patch would need a Verifier | rules (upstream draft; a patch only if small) |
| 3 | Narrow `mc_test_utils` (227 tests) and `mc_test_steps` (109): split them so a test depends on what it imports, and stop the barrel re-exporting everything | E23: 216 tests per test-utility edit; `mc_formatters`, `mc_analytics`, `mc_appearance` and `mc_feature_flags` each reach 227 tests only through `mc_test_utils`; one step re-runs 109 | per edit in those packages, from about 220 tests to the tests that import the piece; transitive radii of 15 utilities shrink | medium: many BUILD and import edits (generated modules come from `mcgen` bricks, so the templates change too) | repo |
| 4 | Asset and font data only where a test loads them: 174 tests list `mc_fixtures_media:asset_files`, 225 list `mc_ds_theme:fonts` | E11: an image edit re-runs 174 tests | image edits from 174 tests to the few that render images | low to medium: a test missing an asset fails loudly | repo |
| 5 | Links stage the whole Dart SDK (16 files, 232 MiB) per link | 500 links × 232 MiB declared inputs | sandbox setup and digests per link, felt most under `--worker_sandboxing` (CI) | low | rules (upstream draft) |
| 6 | A package's `test/` files are data of every test in it (new rules, plan 06 delta 6) | E13: 7 re-runs for 1 that can observe; one app `.feature` reaches 15 tests | per test-file edit, the package's tests down to the one test | medium: tests that read fixtures at run time need them listed | rules (an option) or repo (smaller packages) |
| 7 | App and tests in one output base compile everything twice (X-17) | 167 of 167 app libraries again, 0 identical outputs (`-c dbg` and the `app_debug` variant against fastbuild) | a developer who builds the app and runs the tests: 167 compiles | high: aligning `-c` or the variant changes the app build | rules or repo config; measure first |
| 8 | 55 libraries compiled in both test configurations (23 first-party, 32 external) | Flutter tests' `.flutter.kmod` against pure-Dart tests' `.kmod` | 55 compiles in a clean build | medium | rules |
| 9 | `pubspec.yaml` as a test input (new rules): `mc_ds_tokens`'s reaches 308 tests | the file-level table | pubspec edits are rare: low priority | — | rules |
| 10 | Timed only: `--local_test_jobs` (X-15, now 8), sharding of the long BDD suites (the critical path in F-0089 was one BDD suite) | `TestRunner` is 1st in relative spawn time | wall time of the clean and of the large-radius edits | low | repo |

`tool/ci/affected_tests.sh <base ref>` is built (pure tooling). It prints the floor, and every recorded edit respects it. What it can buy on CI over the disk cache alone:
- **With a warm cache**, `bazel test //...` already re-runs only the changed set. The script then saves the analysis of all 500 test targets and about 4,000 cache lookups and downloads for unaffected actions.
- **With a cold or missing cache** (a fresh runner), it saves building and running every unaffected test: for a leaf edit, 22 of 500.

Measuring that against `bazel test //...` with a warm cache (AC6) needs a timed window.
