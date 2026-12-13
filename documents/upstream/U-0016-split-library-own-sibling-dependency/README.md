# U-0016: `analyzer_split_summaries` analyses a split library with a sibling dependency from source

## Filing
- **Filed:** not yet (draft; the TL files).
- **Title:** `analyzer_split_summaries`: a split library that depends on a sibling is analyzed from source
- **Target:** https://github.com/SimpleSoftwareOrg/ai_rules_dart (issues; module `rules_dart`); a follow-up to #237 / #283 / #292 (fixed by #242, #291 and #295)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (a `git_override` of upstream `main` at `e92518c8`; no file of ours).

| | |
|---|---|
| Upstream | SimpleSoftwareOrg/ai_rules_dart, module `rules_dart` |
| Base | upstream `main` at `e92518c8` (2026-12-13, after #291 and #295); `_own_keys_conflict` and its comment unchanged there |
| Kind / severity | perf: the last source-mode analyses of a split package. S3 (13 of 721 actions, but 45 % of a clean build's analysis action time, and nearly all of it after a body edit in a widely used library) |
| Found by | T-0097 step 3: with queue patches `ai_rules_dart/0001-0004` (#242, #291, #295) and the flag on, all 65 split library targets of `mc_test_utils` and `mc_test_steps` build a summary, but 13 of them (`:session`, `:init_flow`, `:golden`, `:test_container`, the barrel, `mc_test_steps`' barrel and 7 steps) are analysed from source (`documents/evidence/T-0097/s3-counts5.md`; seeds control row 7) |
| Status | **Issue draft** with a standalone repro, run on 2026-12-13 (reproduces) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).
