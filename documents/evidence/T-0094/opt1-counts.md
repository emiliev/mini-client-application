# T-0094 OPT 1: analysis off the test path, counts before and after (no timing)

- **Before:** `T0089-new-clean-counts` (clean) and the B3 series `T0089-new-smoke-b` and `T0094-edits-b3-1`, on `8da1b00d` (code-identical to `f35ec4eb`).
- **After:** the B3 series `T0094-opt1-after` on a private clone of `28236c62` (OPT 1). Counts only, one variant per edit, on a shared machine.

| Build | Before | After | Change |
|---|---|---|---|
| clean `test //...`, all spawns | 4,454 | **3,539** | −915 (−20.5 %) |
| `DartAnalyze` | 500 | 0 | −500 |
| `DartFormat` | 414 | 0 | −414 |
| `DartAnalyzerSummary` + SDK summaries | 285 | 285 | 0 (see below) |
| `DartKernel` | 791 | 790 | −1 |
| everything else (import checks, links, per-test actions, tools, genrules) | 2,464 | 2,464 | 0 |
| null build | 0 | 0 | |
| E01 leaf body | 44 spawns, 20 tests | 44 spawns, 20 tests | 0 |
| E03 `mc_prelude` body | 660 spawns, 323 tests | 660 spawns, 323 tests | 0 |
| E20 `mc_paging` body | 344 spawns, 168 tests | 344 spawns, 168 tests | 0 |

**Reading:**
- A clean test build loses a fifth of its spawns: all of `DartAnalyze` and `DartFormat`.
- Body edits do not change, because they never re-ran the analysis (the summaries cut it off). API edits (E02, E04, E21) did re-run dependents' analysis, and lose it now; they are not in this smoke.
- **The analyzer summaries stay.** 285 `DartAnalyzerSummary` spawns still run in `test //...`, and in the after-run's exec log nothing but other summaries reads them: no kernel compile, link, import check or test. A sim build of the app builds none.
- This is a new rules-side candidate (number 11): dead work in every test build, about 6 % of the remaining spawns. Re-check it on T-0093's pins.
- The 1,199 estimated in step 1 counted these summaries in. The measured gain is 915.

**Coverage:** [`opt1-lint-seeds.md`](opt1-lint-seeds.md) (`tool/checks/T-0094-OPT1_lint_catches_seeds.sh`, on a clone of `28236c62`). An analyzer seed and a format seed, each in `lib/` and in `test/`, every one fails `build --config=lint`. Lint is clean without seeds, and `test` with the analyzer seed in a test file passes. Under `test` the aspect only ever covered the test targets themselves (F-0012), while `--config=lint //...` covers every target.

**Merge gates** (`tool/checks/tl_merge_gates.sh`, `MC_TL_GEN_SINCE=origin/main`): all 20 green, 500 of 500 tests, tree clean.
