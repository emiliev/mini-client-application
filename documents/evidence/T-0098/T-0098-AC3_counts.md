# T-0098-AC3: `DartAnalyze` in source mode and the analyses re-run after E01 to E04

Given the bumped tree, when the counts run, then the number of `DartAnalyze` actions in source mode is reported
(expected 0) with the analyses re-run after E01 to E04.

`python3 -I tool/perf/run_matrix.py run --run-id T-0098-engineer-counts --cells series:B4 --tree HEAD
--counts-only --shared-machine --edits E01 E02 E03 E04 --repeats 1 --n-null 1 --n-nr 1` on `c1811bf1` (a private
clone, own output base; on battery, so counts only, no timing). Report: `step9/counts.md`
(`tool/perf/analyzer_report.py`); records: `step9/counts-results.jsonl.gz`.

| | T-0097 (`s3-counts5.md`, 0.44.0 + queue patches) | T-0098 (1.1.0) |
|---|---|---|
| `DartAnalyze` in source mode, clean lint | 13 of 721 | **0 of 721** |
| analyses re-run after E01 (leaf body) | 1 | **1** |
| E02 (leaf API) | 25 | **25** |
| E03 (core body, `mc_prelude`) | 12 | **1** |
| E04 (core API) | 469 | **469** |

The 11 analyses E03 no longer re-runs are the split libraries of `mc_test_utils` and `mc_test_steps` that analysed
themselves from source (U-0016, fixed by #334). With `--@rules_dart//dart:analyzer_split_summaries=false` 274 of
719 analyses fall back to source mode (`step3/split_summaries_on_off.md`).
