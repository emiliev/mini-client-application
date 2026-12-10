# U-0010: every `test/` fixture is `data` of every test of the package

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/196 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script).

- **Title:** Every fixture under `test/` is `data` of every test of the package, with no way to narrow it
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, modules `rules_dart` (`project_test_files`) and `rules_flutter` (the `flutter_test` macro) |
| Base | `rules_dart-v0.44.0`, `rules_flutter-v0.49.0` |
| Kind / severity | feature request / perf, S3 |
| Found by | T-0094 step 1 (E13: a `.feature` edit re-runs 7 tests for 1 that can observe it); drafted in T-0095 (candidate 5) |
| Patch | none (the shape of the opt-out is upstream's choice) |
| Status | **Issue draft** with a standalone repro (3 tests re-run for an edit that 1 can observe; 1 with the package-boundary workaround). Nothing is filed (Q-013) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).

**Workspace-side options** (a note for T-0094; nothing changed here):
1. **Package boundary, as in the repro.** A `BUILD.bazel` in the fixture directory, with the fixtures named in `data` by the tests that read them. For our BDD suites, `test/feature/` holds the `.feature` files, the generated `*_test.dart` and the suite main, and `mc_bdd_tests` globs them from the package. A boundary there means the `.feature` files and the generated tests live in, or are exported from, `test/feature/BUILD.bazel`. That is a change to `mc_bdd_tests`, `buildgen` and `tool/gen.sh`'s layout in every BDD package.
   - Gain per `.feature` edit: from every test of the package (7 in E13; 15 in the app) to the one BDD suite.
2. **Smaller packages.** Fewer tests per package means fewer tests per fixture edit. This is the coarse version of option 1.
3. **Wait for the opt-out.** With `test_data = False` on generated tests and their fixtures named explicitly, the layout can stay.

`.feature` edits are rare outside generator work, so option 1 is worth it only if the timed A/B of E13 shows the re-runs matter.
