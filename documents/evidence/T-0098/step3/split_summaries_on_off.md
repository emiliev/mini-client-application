# T-0098 step 3: `--@rules_dart//dart:analyzer_split_summaries` on rules_dart-v1.1.0 (counts only)

Tree: `0fe3b0ed` (the pins at 1.1.0, the queue empty, `.bazelrc` unchanged). Own output base.

1. `tool/bazelw build --config=analyze --keep_going //... --execution_log_json_file=<on>` as configured (the flag on).
2. The same with `--@rules_dart//dart:analyzer_split_summaries=false` (only the actions the flag changes run again).

Source mode is `tool/perf/analyzer_report.py`'s definition (T-0097): a `DartAnalyze` that stages more than 100
`.dart` files of external packages. Counted by a throwaway script over the two exec logs; the full per-target
list of run 2 is `split_summaries_on_off.txt`.

| Run | `DartAnalyze` | in source mode | `DartAnalyzerSummary` |
|---|---|---|---|
| 1, flag on (clean on this output base) | 719 | **0** | 174 |
| 2, flag off (re-run only) | 274 | **274** | 0 |

Both builds pass with no diagnostic.

**Decision:** the flag stays. In 1.1.0 it still exists (`//dart:analyzer_split_summaries`, a `bool_flag`), is still
opt-in (`build_setting_default = False`) and is marked experimental (1.0.0). Without it 274 analyses (every target
that reaches the split `mc_test_utils` / `mc_test_steps` packages) go back to analysing their whole closure from
source; with it, none does. T-0097 had 13 of 721 in source mode with the queue patches; #334 (our #330, U-0016)
removed those 13. The risk upstream names (a `part` listed in another target than its library) stays guarded by
`tool/checks/T-0097-S3_dart_files_in_targets.sh` (CI gate 17).
