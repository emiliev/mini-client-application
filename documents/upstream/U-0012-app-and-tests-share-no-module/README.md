# U-0012: a debug app and the tests share no kernel module

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/198 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script).

- **Title:** A debug app and the tests over the same libraries share no kernel module
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_flutter` |
| Base | `rules_flutter-v0.49.0`, `rules_dart-v0.44.0` |
| Kind / severity | perf, works as designed; a question, not a bug. S4 |
| Found by | T-0094 step 1 (X-17: 167 of 167 app libraries compiled again, 0 identical outputs); drafted in T-0095 (candidate 6) |
| Patch | none |
| Status | **Issue draft (question)** with a standalone repro. Nothing is filed (Q-013) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).

What differs: the configuration (`-c dbg` against fastbuild), the output stem (`.app_debug.tracked`, kept apart on purpose) and `--track-widget-creation` / `--output-env-record`. Nothing on our side would make them share today.
