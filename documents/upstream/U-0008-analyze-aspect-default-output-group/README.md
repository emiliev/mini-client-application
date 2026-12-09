# U-0008: `dart_analyze` builds the closure's summaries whenever it is attached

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
