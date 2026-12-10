# T-0094 OPT 3: the review fix round (counts, no timing)

## The five findings and three nits

**1. Fix 1 (`7bfbf96c`): the step barrel exports the internal failure names.**
- The barrel no longer exports `src/backend_failure_names.dart`. Nothing outside the step package used it.
- `split_imports_test.dart` now checks that every name each barrel's whole export closure declares is in `split_libraries.dart`.
- Negative control: with the export put back, that test fails, naming the barrel.

**2. Fix 2 (`66434b05`): the T-0029 checks still assumed the old layout.**
- **`T-0029-AC3_scaffold.sh`:** rewritten. `//tool/bdd:scaffold` was retired by ADR-0019, so the script already failed before OPT 3.
  - It now runs `tool/gen.sh --scaffold` on `spike/bdd_sample` and checks the `mc_test_steps/data_table.dart` import.
  - It then generates the suite and lints it, and restores the package.
  - Result: PASS (`opt3-fix/T-0029-AC3_scaffold.md`).
- **`T-0029-AC5_stock_fallback.sh`:** now lists `lib/<group>/<step>.dart` and uses the session header. Result: PASS (`opt3-fix/T-0029-AC5_stock_fallback.md`).
- **Other readers of the old layout:** a grep of `tool/checks`, `tool/ci`, `tool/test` and the e2e scripts finds only `T-0029-AC2_missing_step.sh` and `T-0029-AC4_no_analyzer.sh`.
  - Both test the retired in-build BDD generator. AC2's `test/negative` targets have had no BUILD file since T-0086, and AC4 reads a generated file from `bazel-bin`.
  - Both were dead before OPT 3; I left them unchanged.
- **Gates:** no T-0029 script runs in any gate (`tl_merge_gates.sh`, CI).

**3. Fix 3 (`5b8a56db`, `1c63b7d0`): `tool/gen.sh` leaves a buildable tree.**
- After generating, `tool/gen.sh <pkg>` runs `mcgen buildgen` for the BUILD files buildgen owns: feature packages and generated wiring groups.
- With `--check`, a stale owned BUILD file fails the check.
- For a hand-written BUILD file, `tool/gen.sh` itself reports a line `MISSING_DEP <pkg>/BUILD.bazel: add "//utility/mc_test_steps:<step>" to the deps of mc_bdd_tests(...)`. It reads the suite call and the list variables it names.
- **Unit tests:** `tool/gen/test/suite_deps_test.dart`, with the exact scenario.
- **End to end:** `tool/checks/T-0094-OPT3_gen_buildable.sh`, on a clone, adds "And nothing overflows" to `teams_roster` (owned) and to `spike/bdd_sample` (hand-written). Result: PASS (`opt3-fix/T-0094-OPT3_gen_buildable.md`).

**4. Fix 4 (`9457d1f2`): comments and strings are scanned in one pass.**
- Strings are matched before comments: raw, triple-quoted, nested interpolation, and nested block comments.
- Tests cover `'test/**/*.dart'`, `'https://…'`, raw and triple-quoted strings, and a library used only after such a string.
- **Re-checking the migration:** `mcgen split-imports --check` over the tree changes nothing. Re-splitting all 540 migrated files from their pre-OPT-3 content with the new scanner gives exactly the imports they have now: 0 differ.

**5. Fix 5 (`5e5f5307`, `17bc387f`): `moved_from` is applied everywhere.**
- `edit_baselines.py --tree-root <checkout of the measured commit>` reads labels, imports and the moved path from that tree. `--side A|B` reads one side of an `ab` run.
- `edits.expected_terms(edit, build, root)` swaps the edited file's label for the one the tree has. `run_matrix.py resolve` passes the tree.
- The test covers both layouts.

**Nit 6 (with fix 5):** `DartKernelBig` counts as a compile in both columns. `DartOutlineStable` is left out of the compile total and has its own column, `outline_copies`.

**Nit 7 (`52d15c52`):** a step file below its group fails in `tool/gen` (test added) and at load time in `utility/mc_test_steps/BUILD.bazel` (checked with a probe file).

**Nit 8 (`1ac7ee74`):**
- The `mcgen` shared-step comment is corrected.
- `T-0029-AC5` line 96 is corrected in fix 2.
- `documents/plan/05-testing-and-bdd.md` is for the TL to change:
  - line 293: `utility/mc_test_steps/lib/src/<group>/` should be `lib/<group>/`;
  - line 678: `//utility/mc_test_steps:step_index.json` is gone (tool/gen indexes `lib/<group>/*.dart`);
  - line 929: `bazel run //tool/bdd:catalogue` and `step_index.json` are gone.

**Bricks (`224cc591`):** `feature_search_build` and `feature_section_detail_package` name no barrel. `mcgen gen` runs `tool/gen.sh`, which now runs buildgen, so a new module's BUILD file gets the per-library deps at once. The mcgen suite passes: 494 tests.

## Proof of fix 5: a counts-only A/B across the layout change
`run_matrix.py ab --counts-only --shared-machine --base 7b8921fb --head 1c63b7d0 --builds B3 --edits E24 E28 --pairs 4 --no-control` (`T0094-opt3-ab-floor2`). The floors come from `edit_baselines.py --side A|B --tree-root <clone of that side>` and that side's `bazel query` graph.

| Edit | Side | Spawns (4 pairs) | Tests re-run | Floor | Ideal | Links | Outside the floor |
|---|---|---|---|---|---|---|---|
| E24 | A (`7b8921fb`, before) | 219 ×4 | 108 | 109 | 108 | 109 | 0 |
| E24 | B (after) | 6 ×4 | 2 | 2 | 2 | 2 | 0 |
| E28 | A | 445 ×4 | 216 | 227 | 216 | 227 | 0 |
| E28 | B | 44 ×4 | 21 | 21 | 21 | 21 | 0 |

- **The old behaviour, for contrast:** side A judged against this checkout (the default root) gives floor 0 and every re-run "outside the floor": E24 108, E23 216.
- **The verdict is "inconclusive" by design:** counts-only records are not timing-valid.
- **A first attempt** (`T0094-opt3-ab-floor`, under heavy machine load) stopped at side B's warm clean build. One test case failed: `discovery_search_typing` "Clearing the recent searches while a search is being saved forgets that one too" (T-0046-AC6), at "I see 'Search for characters and comics by name.'".
  - OPT 3 changed only that suite's imports.
  - The scenario waits for real storage I/O with `mcFinishStorageIo`, which stops after 50 ms (25 rounds × 2 ms) with no change in the storage directory. The likely cause: with the machine loaded (three Bazel builds at once), a write that hadn't started yet came after that quiet window.
  - Pre-existing and load-dependent. It passed in every gate run and in the second A/B. I did not re-run it to make it pass. Recorded as pending.

## On the merged tree (`4edfd523`: the fix round plus `origin/main` `1fa40102`, T-0095 patch 1)

**Gates:** `tool/checks/tl_merge_gates.sh`, 22 gates, with the full `tool/gen.sh --check --all` (1,004 s). All exit 0, `one_test_asset_tree` included, so the 61 new library targets add no asset bundle. 500 of 500 tests pass, 216 of them executed, and the tree is clean.

**JUnit cases:** 5,592 on 500 targets, identical to OPT 2's set, all pass.

**Clean `test //...`** (warm-clean cell, executed spawns):

| | Spawns | `DartKernel` | `DartOutlineStable` | `DartImportCheck` |
|---|---|---|---|---|
| `1fa40102` (before OPT 3) | 3,249 | 818 | 308 | 676 |
| `4edfd523` (after) | 3,432 (**+183**) | 879 | 369 | 737 |

**E24 on the merged tree:** 108 / 109 → 2 / 2 test runs / links.

## Flake check
`--runs_per_test=20 --nocache_test_results` on the test targets of the two split packages, the ones OPT 3 rewired most. OPT 3 adds library targets, no test target.
- `//utility/mc_test_steps:{analytics_steps,data_table,flag_steps,overlay_steps}_test`
- `//utility/mc_test_utils:{auth_container,flags_container,fonts,formatters_container,golden,harness,init_flow,isolation}_test`

Result: 12 of 12 pass, 20 runs each.
