# U-0011: a pure-Dart library is compiled once per test kind

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/197 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script).

- **Title:** A pure-Dart library reached by both a `dart_test` and a `flutter_test` is compiled twice
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, modules `rules_dart` (`dart_test`'s transition, the VM module) and `rules_flutter` (the Flutter module) |
| Base | `rules_dart-v0.44.0`, `rules_flutter-v0.49.0` |
| Kind / severity | perf / S4 for clean builds (55 of 819 module compiles), S3 for body edits in shared libraries (2 compiles instead of 1) |
| Found by | T-0094 step 1 (kernel anatomy), plan 06 §2.2 T3; drafted in T-0095 (candidate 4) |
| Patch | none (sharing needs one platform and one URI scheme for both variants: upstream's design question) |
| Status | **Issue draft** with a standalone repro (2 compiles of one library, the differing arguments, different dills). Nothing is filed (Q-013) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).

**Workspace side (note for T-0094).** The duplicate exists because a library is reached by both a `dart_test` and a `flutter_test`.
- Running the pure-Dart tests of those packages as `flutter_test` would remove it. Those tests would then run on `flutter_tester` instead of the VM, although nothing in their closure is Flutter; it is not worth it for 55 compiles.
- Nothing in our `.bazelrc` or macros causes it.
