# U-0009: every `DartKernelLink` declares the Dart VM and the SDK snapshots

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/195 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script and patch).

- **Title:** Every `DartKernelLink` declares the Dart VM and the SDK snapshots, which the AOT `kernel_link` never reads
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** yes. `patch/0001-perf-kernel-stage-only-dartaotruntime-for-an-AOT-ker.patch` applies with `git am` to `rules_dart-v0.44.0` (checked on a fresh clone, T-0095); its author line is neutral (`Downstream Contributor <noreply@example.invalid>`). Open the issue first, then the PR from that commit, with the issue text as its body.
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_dart` |
| Base | `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`) |
| Kind / severity | perf / S4 for local builds with workers (links are about 0.3 % of spawn time), S3 for sandboxed links and remote execution |
| Found by | T-0094 step 1 (kernel anatomy: 16 SDK files, 232 MiB per link); root cause and fix T-0095 (candidate 3) |
| Patch | [`patch/0001-perf-kernel-stage-only-dartaotruntime-for-an-AOT-ker.patch`](patch/) (fork commit, neutral author). **Not in our queue:** for us the saving is in sandboxed links (CI's `--worker_sandboxing`) only, too small to carry a patch for; filing the issue is the better route |
| Status | **Issue draft with a proposed fix**: root cause in the source, standalone repro on the release tag (before and after), fork tests, a full downstream test run with every link in the sandbox. Nothing is filed (Q-013) |

Files:
- [`issue.md`](issue.md): the issue, with the analysis and the proposed change;
- [`evidence.md`](evidence.md);
- [`repro/run.sh`](repro/run.sh) (`PATCH=` for the after case; the release archive has no `dart/tests/`, so the script leaves the patch's test file out).

Root cause in one line: `1ed775a5` made `kernel_link` an AOT snapshot run by `dartaotruntime`, but `kernel_link_action` still declares `exec_sdk.runtime_files` (what `dart` needs to run a kernel) as inputs and tools of every link.
