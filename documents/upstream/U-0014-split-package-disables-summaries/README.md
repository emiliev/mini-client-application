# U-0014: a package split across targets turns off summary analysis for its dependents

## Filing
- **Filed:** 2026-12-12 by the TL as https://github.com/Mivr/ai_rules_dart/issues/237 ; the exact text is `filed.md` in this folder (`issue.md` with a "checked on" footer and the attached script).
- **Title:** A package split across targets turns off summary analysis for everything that uses it
- **Target:** https://github.com/Mivr/ai_rules_dart (issues; module `rules_dart`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archive and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_dart` |
| Base | `rules_dart-v0.44.0`; `_summaries_ready` is unchanged on `main` at `b0156a9c` (read 2026-12-12) |
| Kind / severity | perf: 97 % of the lint build's analysis time. S2 |
| Found by | T-0097 counts (`B4-D-warmclean`): 268 of 717 `DartAnalyze` actions stage their whole closure; all 268 reach `//utility/mc_test_utils` or `//utility/mc_test_steps`, which T-0094 OPT 3 split into one target per library |
| Our side | merging the split packages back would restore summaries and undo OPT 3's test-build gains (F-0097); not recommended while upstream answers |
| Status | **Issue draft** with a standalone repro, run on 2026-12-12 (reproduces). Filed 2026-12-12 as #237 |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).
