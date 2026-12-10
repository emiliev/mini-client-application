# U-0008: `dart_analyze` builds the closure's summaries whenever it is attached

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/194 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script and patch).

- **Title:** `dart_analyze` builds the closure's analyzer summaries whenever it is attached, even when no analysis is requested
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** yes. `patch/0001-perf-analyze-keep-the-closure-s-summaries-out-of-the.patch` applies with `git am` to `rules_dart-v0.44.0` (checked on a fresh clone, T-0095); its author line is neutral (`Downstream Contributor <noreply@example.invalid>`). Open the issue first, then the PR from that commit, with the issue text as its body.
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_dart` |
| Base | `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`) |
| Kind / severity | perf / S3 (285 of 3,878 spawns of our clean `bazel test //...`, about 6 % of summed spawn time, read by nothing) |
| Found by | T-0094 OPT 1 (summaries left after the output groups moved to lint) and OPT 1b (the cause: the aspect's `default` group); re-checked on the tag and drafted in T-0095 (candidate 2) |
| Patch | [`patch/0001-perf-analyze-keep-the-closure-s-summaries-out-of-the.patch`](patch/) (fork commit, neutral author). **Not in our queue:** the workspace workaround (T-0094 OPT 1b: the aspect only under `build:lint`) removes the cost for us |
| Status | **Issue draft with a proposed fix**: root cause in the source, standalone repro on the release tag (before and after), a new fork test. Nothing is filed (Q-013) |

Files:
- [`issue.md`](issue.md): the issue, with the analysis, the proposed change and the workaround;
- [`evidence.md`](evidence.md);
- [`repro/run.sh`](repro/run.sh) (`PATCH=` for the after case; the release archive has no `dart/tests/`, so the script leaves the patch's test files out).
