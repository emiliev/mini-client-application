# T-0094 OPT 3: one Bazel target per step and per test utility (counts, no timing)

Every run is on a private clone with its own output base, on a shared machine, `--counts-only`.

| Pins | Before | After |
|---|---|---|
| old pins | `406fc99a` (= OPT 2) | `4aec2c0f` |
| new pins (T-0093) | `origin/main` `7b8921fb` | `b2c9ac3f` (merge `dd479fb0` plus the tool/perf update) |

## The split-package question (both pin sets)
The answer is yes: several `flutter_library` targets may share one `package_name`. There is one kernel module per target, nothing is compiled twice, and dependents' entry compiles read no sources of the split package. The probe and its details are in the task Log's OPT 3 design and in F-0094.

## Edit re-runs, measured (B3, one measured variant each)
The cells are the test runs (`TestRunner`) and links (`DartKernelLink`). Every edit recompiles one module and does one import check, before and after.

| Edit | File | Old pins, before | Old pins, after | New pins, before | New pins, after | Static floor after | Predicted |
|---|---|---|---|---|---|---|---|
| E23 | `mc_test_utils` `test_flags` (in the session) | 216 / 227 | 192 / 199 | 216 / 227 | 192 / 199 | 199 | 192 |
| E24 | step `i_cancel_the_dialog` | 108 / 109 | **2 / 2** | 108 / 109 | **2 / 2** | 2 | 2 |
| E27 | `mc_test_utils` `test_container` | 216 / 227 | 179 / 186 | 216 / 227 | 179 / 186 | 186 | 179 |
| E28 | `mc_test_utils` `golden` | 216 / 227 | **21 / 21** | 216 / 227 | **21 / 21** | 21 | 22 |
| E29 | step `the_backend_serves` (the most used) | 108 / 109 | 81 / 81 | 108 / 109 | 81 / 81 | 81 | 81 |

- **Links equal Bazel's static floor exactly**, so no re-run falls outside it. The test runs are 0 to 11 fewer than the links: a test whose linked kernel comes out unchanged is not run again.
- **E23 and E27 stay high by design.** `mcTestWidgets` needs the flags, the backend harness, the mocks and the fonts (199 session users), and most feature tests use `initFlow` and the DI test container (186).
- **E29 in the first before run** was a string-concatenation edit that compiled to the same kernel (3 actions, no link). It is now an `assert`, re-measured as `T0094-opt3-before-e29`.
- **The new pins re-run exactly what the old ones do.** A body edit's `DartOutlineStable` is an action-cache hit (its `.koutline.raw` input does not change), so it never executes in these cells.

## Clean `test //...` (the warm-up clean build of each run)
| | Old pins, before | Old pins, after | New pins, before | New pins, after |
|---|---|---|---|---|
| executed spawns | 3,252 | 3,374 (+122) | 3,591 | 3,774 (+183) |
| `DartKernel` | 789 | 850 | 818 | 879 |
| `DartOutlineStable` | none | none | 308 | 369 |
| `DartImportCheck` | 676 | 737 | 676 | 737 |

The cost is the predicted 61 new library modules (the step library goes from 1 module to 54, and `mc_test_utils` from 1 to 9 plus the barrels), each with an import check. On the new pins each also gets an outline copy.

## Blast radius (`bazel query`, the floor)
- **Packages above half of the 500 tests:** 25 before, **18** after (predicted 19).
- **Below half after the split:**

  | Package | Before | After |
  |---|---|---|
  | `mc_analytics` | 258 | 233 |
  | `mc_appearance` | 252 | 226 |
  | `mc_feature_flags` | 251 | 226 |
  | `mc_formatters` | 248 | 222 |
  | `mc_fixtures_identity` | 259 | 212 |
  | `mc_event_bus` | 275 | 250 |
  | `mc_session` | 274 | 249 |
  | `mc_api_auth` | 272 | 246 |

- **About 20 to 24 tests fewer each:** `mc_mocked_backend`, `mc_di`, `mc_prelude`, `mc_monitoring`, `mc_storage`, `mc_api_errors`, `mc_config` and `mc_api_client`.
- **Unchanged:** the DS chain (`mc_ds_tokens` and the packages above it) and `mc_feature_flow`.
- **Step files** (51): every one reached 109 tests before. After, the median is 6 and the maximum 81 (`the_backend_serves`).
- **`mc_test_utils` files** (all 227 before):

  | File | After | Predicted |
  |---|---|---|
  | `session`, `mocks`, `test_flags` | 199 | 192 |
  | `backend_harness` | 200 | 193 |
  | `fonts` | 221 | 215 |
  | `test_container` | 186 | 179 |
  | `fixture_assets` | 175 | 176 |
  | `init_flow` | 166 | 166 |
  | `golden` | 21 | 22 |
  | the barrels | 0 | 0 |

- **The prediction** came from the query graph rewired by a scan of the names each target's files use. It undercounted the session's users by 7, because the scan missed some indirect uses.

## Unchanged behaviour
- **JUnit cases:** `tool/perf/junit_cases.py`, over every testlogs directory of the merge gates' output base on the new pins, against OPT 2's set. 5,592 cases on 500 targets, identical, all pass.
- **Goldens:** no `.png` changed between `origin/main` and HEAD.

## `affected_tests` against the measured re-runs (new pins' tree)
`tool/perf/affected.py --files <file>` (the logic of `tool/ci/affected_tests.sh`) gives the measured set exactly:
- E24's `i_cancel_the_dialog.dart` gives 2 targets, `//feature/settings/settings_appearance:bdd_test` and `//utility/mc_test_steps:overlay_steps_test`, the same 2 the edit linked and ran.
- E28's `golden.dart` gives 21 targets, the same 21.

## Gates
`tool/checks/tl_merge_gates.sh` on `b2c9ac3f` (the new pins), with the full `tool/gen.sh --check --all` (1,488 s): **all 21 gates exit 0**, `dart_matches_flutter` included. 500 of 500 tests pass, 217 of them executed, and the tree is clean.
- An earlier run on `4aec2c0f` (old pins) failed `format` and `mcgen_gates` on one unformatted test file, fixed in `b16aa349`.
