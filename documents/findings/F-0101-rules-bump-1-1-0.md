# F-0101: rules_dart / rules_flutter 1.1.0: the queue empties, the macOS workaround goes, the Bazel analysis excludes what `dart analyze` excludes

- **Date:** 2026-12-19
- **Author:** crew: Engineer (T-0098)
- **Type:** Library behaviour, Spike, Lesson
- **Related:** T-0098, T-0093, T-0095, T-0097, ADR-0020, F-0093, F-0100, U-0006, U-0007, U-0013 to U-0016

## Summary
- **The bump** from `rules_dart-v0.44.0` / `rules_flutter-v0.49.0` to `rules_dart-v1.1.0` / `rules_flutter-v1.1.0`
  (`SimpleSoftwareOrg/ai_rules_dart`) needed no change to any test, BUILD file or source file. `test //...` passes
  504 of 504 executed, `tool/ci/ci.sh` 17 of 17, the Bazel-built simulator app boots.
- **The patch queue is empty.** All five patches were upstream's own (#213, #242, #291, #295), released in
  0.45.0 / 0.51.0; each original is an ancestor of the 1.1.0 commits. Their flags keep their names
  (`--@rules_flutter//flutter:test_assets`, `--@rules_dart//dart:analyzer_split_summaries`), so the `.bazelrc`
  lines and `//:test_assets` stay as upstream's own mechanism.
- **F-0093's macOS workaround is obsolete.** Since 0.45.0 (#207) the AOT tools are Mach-O snapshots on macOS; the
  prebuilt pub scanner (Dart 3.14.4's `dartaotruntime`) runs. `--repo_env=RULES_DART_TOOLS=source` is gone.
  `dart_version = "3.13.5"` no longer matters to the build (every action uses the Flutter SDK's Dart and the
  3.13.5 module compiler with or without it) but stays, because CI gate 14 requires it.
- **The Bazel analysis now excludes the committed generated code (#241).** 0.44 analysed all 969 committed
  generated files (`*.g.dart`, `*.freezed.dart`, `*.config.dart`, gen-l10n, generated BDD tests): the excludes of the
  included `mc_analysis` ruleset were not applied (U-0013). 1.1.0 excludes all 969, as `dart analyze` does. Parity
  seed S14 goes from "Bazel only" to "same".
- **Analysis from summaries everywhere.** With `analyzer_split_summaries` on: 0 of 721 `DartAnalyze` in source
  mode (13 with the T-0097 patches); off: 274. Analyses re-run after E01-E04: 1 / 25 / **1** / 469 (E03 was 12, #334).
- **#336** (findings across packages) brought no new diagnostic into our code.

## Evidence
All in `documents/evidence/T-0098/`:
- `upstream-originals-in-release.tsv`: GitHub compare of each queue patch's original (and #334, #241, #336, #207,
  #214, #204) against the release commits: all `ahead, behind_by=0`.
- `step2/rules_fork_check_verified.txt`: `rules_fork.sh check` verifies commit, subdir and url tag for both modules
  against private clones of the new remote; no tool change needed.
- `step3/split_summaries_on_off.md`: 0 vs 274 source-mode analyses.
- `step3/gate15_one_test_asset_tree.md`: one shared tree, plus the rules' own shader bundle (below).
- `step4/4a_result.md`, `step4/4b_result.md`: the two macOS settings, each tried alone on a fresh output base with
  the repository contents cache off.
- `step8/excluded-files-comparison.md`: the exclusion change, measured with a seeded error on both trees.
- `step9/counts.md`, `step9/seeds_control.md`, `step9/parity.md`: counts (counts-only, on battery: no timing),
  the split-summaries seeds control (PASS), the parity check (PASS; S14 better, every other seed as before).
- `ci-local/summary.md` (17/17), `boot/boot.txt` and `boot/boot-dev.png`, `flake/`, `e2e/`.

## What changed for us, and the gotchas
1. **A release tag is an annotated tag.** `git ls-remote --tags` gives the tag object (`619d3d7e`, `ac438f9b`) and,
   on the `^{}` line, the commit (`bdb14f9e`, `f7406d15`). The `# rules_fork:` comment needs the commit;
   `rules_fork.sh check` peels with `^{commit}` and would refuse the tag object.
2. **The release archives hold neither the changelogs nor `docs/upgrading.md` / `docs/SUPPORT.md`.** The
   changelog of each release is its GitHub release body (`/repos/SimpleSoftwareOrg/ai_rules_dart/releases`); the
   upgrade and support pages are at the repository root. At the 1.1.0 tag, several upgrade entries for changes
   the 1.0.0 notes list are still headed "Unreleased".
3. **The tester shaders are one shared `FlutterAssets`** (`@rules_flutter//flutter/private:tester_shaders`, 1.0.0
   "compiles the framework's two shaders once for all tests"), an implicit dependency of every `flutter_test`.
   Gate 15 sets that one rules-owned action aside (it fails if there are more than one).
4. **The consumer preset now caps worker pools** (`dart/consumer.bazelrc`): `DartAnalyze=2` (small
   `DartAnalyzerSummary` actions share that pool through `worker-key-mnemonic`), `DartKernelLink=1` and
   `DartFormat=1`, the `*Big` pools 1. Only `DartAnalyze=2` binds (2 singleplex workers): `DartKernelLink` and
   `DartFormat` are multiplex workers, one process per worker key whatever `--worker_max_instances` says, and
   Bazel ran 8 `DartFormat` and 4 `DartKernelLink` requests at once; `--worker_max_multiplex_instances` is the
   flag that bounds them (T-0098 review, `review/item4_workers_*.md`, draft U-0018). On 0.44 a clean lint had 8 analyzer workers alive;
   the counts run shows 2 resident after the clean build (5.4 GiB in 13 processes, against 7.2 GiB in 24 in
   T-0097's counts, not a like-for-like measurement). The TL's timed window should compare the caps.
5. **Graph mnemonics** (`step9/mnemonics-*-graph.txt`): `DartOutlineStable` is gone; new are `DartFix` (722
   declared in the lint graph, run only for the `dart_fix_*` output groups; `test` turns them off through the
   preset), `DartPatchSnapshot`, `DartModuleCompilerKernel`/`Snapshot`, `DartTestRunnerSnapshot`,
   `FlutterAssetsToolKernel`/`Snapshot`, and the pools `DartAnalyzeBig`, `DartAnalyzerSummaryBig` (none of our
   packages is big enough). `tool/perf` knows them since the T-0098 review (P-146 c): `DartOutlineStable` is a hi-only member of K for trees on the old rules; bounds `rules-0.44-ba2fb23.json` and `rules-1.1.0-33073b0.json`.
6. **Two app defaults changed** (rules_flutter 1.0.0). `flutter_ios_app` now defaults to iPhone and iPad
   (`UIDeviceFamily` `[1,2]`, as stock `flutter create`). Plan 03 §5 says iPhone only and iPad support is a
   product decision not taken, so every app sets `families = MC_IOS_FAMILIES` (`["iphone"]`, `tool/bazel/defs.bzl`)
   and is `[1]` again (T-0098 review). The version now comes from the pubspec (0.1.0, `CFBundleVersion` 0.1.0); kept.
7. **`test_data`**: our packages are rules_flutter projects, so a `flutter_test` gets every non-Dart file under
   its package's `test/` as data. The BDD suites read none of them; `mc_bdd_tests` now passes `test_data = False`
   (181 files off the 86 suites, all pass).
8. **Gate 12 rarely fires now.** rules_flutter 0.51.0's `flutter_library` macro appends the package's own
   `pubspec.yaml` to `data`; gate 12 queries the attributes after the macro, so only a library in a sub-package
   without a pubspec can still fail it.
9. **#337, Gazelle's `# gazelle:dart_split_limit N`, does not replace T-0094 OPT 3.** It packs one package into
   `dart_library` modules of at most N files, by size; OPT 3 gives every step and test utility of
   `mc_test_steps` / `mc_test_utils` its own target so a suite depends on what it imports. We also generate BUILD
   files with `mcgen buildgen`, not Gazelle.
10. **A seeded lint does not show what `exclude:` does in generated files**: freezed, injectable, gen-l10n and the
   generated BDD files carry `// ignore_for_file: type=lint` (some `type=warning` too). Seed an error.

## Implications / actions
- ADR-0020's pin line moves to 1.1.0 / 1.1.0 and loses `RULES_DART_TOOLS=source` (TL).
- Gate 14 checks a coupling the build no longer has. Proposed: check that the `dart_module_compiler_<version>` the
  Dart actions read equals the Flutter SDK's `dart-sdk/version`, then drop the `dart_version` pin.
- The timed round (T-0098 Parts 2 and 3) should include an arm without the new worker caps.
- The preset's `test --@rules_dart//dart:analyzer_fix_outputs=false` makes every switch between `bazel build` and
  `bazel test` discard the analysis cache (outputs stay shared; nothing re-runs). Draft **U-0017** with a standalone
  repro; moving the line to `common` here costs nothing (nothing of ours uses `dart_fix`) and is proposed to the TL.
