# U-0017: the consumer preset's `test`-only `analyzer_fix_outputs` discards the analysis cache on every `build` ↔ `test` switch

## Filing
- **Filed:** not yet (draft; the TL files).
- **Title:** `consumer.bazelrc`: `test --@rules_dart//dart:analyzer_fix_outputs=false` discards the analysis cache on every build/test switch
- **Target:** https://github.com/SimpleSoftwareOrg/ai_rules_dart (issues; module `rules_dart`)
- **Pull request:** no (an issue only; the fix is one word in `dart/consumer.bazelrc`).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (the release archive of `rules_dart-v1.1.0`; no file of ours).

| | |
|---|---|
| Upstream | SimpleSoftwareOrg/ai_rules_dart, module `rules_dart` |
| Base | `rules_dart-v1.1.0` (`bdb14f9e`), `dart/consumer.bazelrc` |
| Kind / severity | perf, developer loop: a full re-analysis on every switch between `bazel build` and `bazel test` for every consumer that copies the preset. S3 (no wrong result, no re-execution) |
| Found by | T-0098 (the bump to 1.1.0): after re-syncing our `.bazelrc` with the preset, the merge gates printed "Build option --@@ai_rules_dart+//dart:analyzer_fix_outputs has changed, discarding analysis cache" between gate 2 (`test`) and gate 3 (`build --config=lint`) |
| Status | **Issue draft** with a standalone repro, run on 2026-12-19 (reproduces) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh), [`repro/run-2026-12-19.txt`](repro/run-2026-12-19.txt).

## The repro's output (2026-12-19, macOS arm64, Bazel 9.3.0)
With `dart/consumer.bazelrc` verbatim: `build`, `test`, `build` print "discarding analysis cache" on the `test` and
on the second `build` (the first `build` discards it once because the `.bazelrc` was just copied in). With the
line under `common`: only that first `build` does. Every command runs 1 action (outputs are shared; only the
analysis is lost).

## In mini-client
Our `.bazelrc` keeps the preset verbatim (T-0098, the TL's instruction to re-sync with 1.1.0). Nothing of ours
uses `dart_fix` (`git grep dart_fix` is empty), so moving the line to `common` would cost us nothing and would
also drop the 722 `DartFix` actions the lint build declares (`documents/evidence/T-0098/step9/mnemonics-lint-graph.txt`).
Proposed to the TL as a follow-up rather than done, since it departs from the preset.
