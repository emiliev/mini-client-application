# U-0015: `analyzer_split_summaries` misses a target with two dependencies in one split package

## Filing
- **Filed:** 2026-12-12 by the TL as https://github.com/SimpleSoftwareOrg/ai_rules_dart/issues/283 ; the exact text is `filed.md` in this folder. **Closed as fixed on 2026-12-13 by upstream PR #291** ("perf(analyze): summarize a target that depends on two siblings of a split package"), unreleased; #292 (diamond siblings) closed unmerged.
- **Title:** `analyzer_split_summaries`: a target with two dependencies in one split package still has no summary
- **Target:** https://github.com/SimpleSoftwareOrg/ai_rules_dart (issues; module `rules_dart`); a follow-up to #237 / #242
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (a `git_override` of upstream `main` at `24f61a7d`; no file of ours).

| | |
|---|---|
| Upstream | SimpleSoftwareOrg/ai_rules_dart (formerly Mivr/ai_rules_dart), module `rules_dart` |
| Base | upstream `main` at `24f61a7d` (the merge of #242); `_summary_sibling_conflicts` unchanged on `main` at `c556088b` (read 2026-12-12) |
| Kind / severity | perf: #242 does not reach most of the case it was filed for. S2 |
| Found by | T-0097 step 3: with queue patch `ai_rules_dart/0001` (#242) and the flag on, 14 of the 65 library targets of `mc_test_utils` and `mc_test_steps` still build no summary (`:session`, `:init_flow`, `:golden`, 10 steps and the two barrels), and `//feature/trivia/trivia_quiz:flow_scope_test` is still analyzed from source (`tool/checks/T-0097-S3_split_summaries_seeds.sh` row 1) |
| Status | **Issue draft** with a standalone repro, run on 2026-12-12 (reproduces). Filed 2026-12-12 as #283; fixed by #291 (unreleased) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).
