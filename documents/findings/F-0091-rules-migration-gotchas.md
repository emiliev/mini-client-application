# F-0091: Gotchas of moving to rules_dart 0.38 / rules_flutter 0.42

- **Date:** 2026-12-04
- **Author:** crew: Engineer (T-0091)
- **Type:** Library behaviour, Lesson
- **Related:** T-0091, T-0088, T-0090, ADR-0020, ADR-0019, plan 06 §2 (rows 4 to 8, 23 to 25), U-0001, U-0003, F-0019, F-0084

## Summary
The move to `rules_dart-v0.38.0` and `rules_flutter-v0.42.0` (`archive_override` on the release archives) needed no rules patch. Upstream's breaking changes are listed in plan 06 §2. Eight things cost time or would have gone wrong silently:

1. **The pubspec drives the asset bundle, and a library that does not list its own `pubspec.yaml` in `data` is skipped without an error.** Everything behind it in the pubspec graph is skipped too. The app built and the tests passed, but the 72 `mc_fixtures_media` character images were missing from the `.ipa`. Only the asset-manifest comparison (gate (c)) caught it. All 118 first-party `flutter_library` targets (after wave 5) now list it. `buildgen` writes it, and `tool/checks/T-0091-AC3_library_pubspec_data.sh` fails on a library whose `data` lacks its own `//<pkg>:pubspec.yaml`, naming the target. It is CI gate 12 and a TL merge gate.
2. **Tests start in their package's directory.** 86 tests read files by workspace path (the 84 `architecture_test`s after wave 5, plus 2 more), and `mc_config` resolved a `$(rootpath)`. A package path is now simply relative. A path into another package resolves from `$TEST_SRCDIR/${TEST_WORKSPACE ?? '_main'}`, as `mc_test_utils`' golden helper does.
3. **Stock bundles differ from our old bundles,** and that is now correct. The app's decoded `AssetManifest` equals what stock Flutter 3.47.7 `flutter build bundle` writes for the same app, entry for entry. The old rules' hand-written copy of the asset code differed: it did not list the `2.0x/` and `3.0x/` variant files as assets of their own, although our pubspec names those directories; it did list the MaterialIcons font and the framework shaders. So "same as `origin/main`" is the wrong oracle for the manifest; "same as stock" is the right one.
4. **`cycle_breaks` now breaks the build.** The new module compiler cannot compile `dio` without `dio_web_adapter` ("Couldn't resolve the package"). rules_flutter merges pub cycles itself, so F-0019's edge drop is not needed and must go.
5. **`pub.project(lock = ...)` is required.** The `flutter` extension refuses a lock whose pure-Dart workspace members have a `test/` directory unless rules_dart's project index knows them.
6. **The MaterialIcons font for golden tests** is `@flutter_material_fonts//:material-fonts/MaterialIcons-Regular.otf` (`use_repo(flutter, "flutter_material_fonts")`). The `@rules_flutter//flutter:material_icons` target is gone. Apps get the font from `uses-material-design: true`.
7. **A Bazel-selected asset works through `pubspec_srcs`.** The app pubspec names `assets/app_config.json`, and the genrule output at that path in the app's package is what gets bundled, per `--//tool/bazel/config:env` (dev, e2e and perf checked). This was plan 06's risk R3.
8. **An `mcgen` emitter change is not enough.** `mcgen gen` refuses to write while an exemplar differs from its render, so the 8 exemplars' architecture tests were edited by hand. Skeleton files (the ST and developer modules) are written once, so the 8 of those were edited too. The hand-written `trivia_quiz` test was edited as well, including an R7 check that matched `/test/unit/` in an absolute path. A full regeneration (`gen`, `wire`, `buildgen` over all 64 modules) then left every module `--check`-clean.

## Evidence
- `documents/evidence/T-0091/`:
  - `before/` (origin/main `cb301529`) and `after/` (this branch): test targets, JUnit cases, manifests per environment, action counts.
  - `T-0091-AC3_gates_a_c_compare.txt`: (a) 500 targets and 5,593 cases identical to `f6a8cf2a`, read from **every** `bazel-out/*/testlogs` directory (pure-Dart tests write theirs under a `-ST-*` configuration; reading one directory saw only 343 targets, the Verifier's D2).
  - `T-0091-AC3_gate_c_vs_stock.txt` and `stock/`: for dev, e2e and perf, both manifests equal stock `flutter build bundle`'s; the old rules' did not. The TL accepted "equals stock" as gate (c)'s oracle.
  - `T-0091-AC6_action_counts.md`: B4 193,751 → 11,506 actions after wave 5; the lock 23,840 → 1,600 lines.
- The `mc_fixtures_media` images: the before/after bundle lists in the T-0091 log. T-0088's spike showed that `app_core` alone, listing its pubspec, restored them.
- U-0001 on the new rules: `documents/upstream/U-0001-codegen-flutter-closure-reads-sources/evidence-v038.txt`. `dart_build_runner` re-runs on every body-only edit in a dependency, for a pure-Dart closure as well.

## Implications / actions
- **gen-l10n comes back silently with an `l10n.yaml`** (the Verifier's D1): the build and the tests stay green, and only the generator guard (CI gate 13, `tool/checks/T-0091-AC3_no_generator_in_build.sh`) and `tool/gen.sh` refuse it.
- **Test logs live in more than one configuration directory**: a script that reads `bazel info bazel-testlogs` sees only one; read `$(bazel info output_path)/*/testlogs`.
- New hand-written Flutter packages need `data = ["pubspec.yaml"]` on their library. `buildgen`-generated modules get it automatically, and CI gate 12 catches a library without its own pubspec.
- Tests must not read workspace paths relative to the current directory: use package-relative paths, or `$TEST_SRCDIR/_main/...`.
- Gate (c) for a future rules bump: compare the app's manifests with stock `fvm flutter build bundle`, not only with the previous pin.
- `budget16`'s codegen caps are gone. The new mnemonics (`DartModuleCompiler*`, `FlutterAssetsTool*`) need caps calibrated in campaign 2.
