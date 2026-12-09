# U-0008 evidence

## Standalone repro (`repro/run.sh`, `rules_dart-v0.44.0`, Bazel 9.3.0, macOS arm64, Dart 3.13.5)
Before:
```
== spawns per build (fresh output base each, no disk cache)
  A_aspect_no_groups           DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=0 (all spawns 51)
  B_no_aspect                  DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
  C_aspect_dart_analyze        DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=9 (all spawns 60)
```
After (`PATCH=…`):
```
== spawns per build (fresh output base each, no disk cache)
  A_aspect_no_groups           DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
  B_no_aspect                  DartAnalyzerSummary=0 DartAnalyzerSdkSummary=0 DartAnalyze=0 (all spawns 40)
  C_aspect_dart_analyze        DartAnalyzerSummary=8 DartAnalyzerSdkSummary=1 DartAnalyze=9 (all spawns 60)
```
- **A:** attaching the aspect without asking for analysis now costs what not attaching it costs.
- **C (the lint case):** unchanged.

## A consumer (144 packages, 500 tests)
The aspect was attached under `build` in `.bazelrc`, with the output groups only under a lint config. A clean `bazel test //...` on `rules_dart-v0.44.0` / `rules_flutter-v0.49.0` ran 3,878 spawns, among them 281 `DartAnalyzerSummary` and 4 `DartAnalyzerSdkSummary`. In the execution log no other kind of action read them: no compile, link, import check or test. Relative to summed spawn time (a loaded machine), the summaries were 6.0 % and the SDK summaries 0.7 %.

Moving `--aspects` under the lint config (the workaround) took them out of `bazel test`. On `rules_dart-v0.38.0` that took a clean test build from 3,539 to 3,252 spawns (T-0094 OPT 1b).

## Fork tests
- `//dart/tests:analyze_summary_group_test` (new) fails on the release:
  - "dart_analyze must not return a `default` output group";
  - "dart_analyzer_summaries must hold the closure's summaries".

  It passes with the change.
- `//dart/tests:all`: 473 pass. The fork's own `.bazelrc` runs the analysis under `bazel test`, so the analysis tests still get their summaries as inputs.
- Run with Dart 3.13.5 and `RULES_DART_TOOLS=source` set locally (the separate macOS issue).
