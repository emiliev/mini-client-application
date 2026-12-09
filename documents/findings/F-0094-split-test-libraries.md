# F-0094: One Dart package, many Bazel libraries: splitting the test libraries

- **Date:** 2026-12-09
- **Author:** crew: Engineer (T-0094)
- **Type:** Library behaviour
- **Related:** T-0094 (OPT 3), T-0093, ADR-0018, ADR-0019

## Summary
Several `flutter_library` targets can share one `package_name` on `rules_dart-v0.38.0` and on `rules_dart-v0.44.0` / `rules_flutter-v0.49.0`. The kernel compiles **one module per Bazel target**, each against the others' outlines, and compiles no library twice. So a package can be split into one target per public library without renaming it or touching its importers' `package:` names, and a test then depends on the libraries it imports only. T-0094 OPT 3 does this for `mc_test_steps` (one target per step) and `mc_test_utils` (one per seam). Four things come with it:
- **Public libraries outside `lib/src/`:** `mc_arch_check` forbids `package:x/src/` imports across packages, so each split library lives directly under `lib/` (or `lib/<group>/`).
- **Importers name the libraries:** a barrel import depends on everything the barrel exports. `mcgen split-imports` rewrites barrel imports into the libraries a file uses. mcgen applies the same rewrite to every file it emits, so `gen --check` stays byte-identical.
- **Every split target lists the package's `pubspec.yaml` in `data`:** the T-0091 gate requires it of every `flutter_library`.
- **The step library's name scan needs care:** a `final Map<..> _x = …` line used to read as a function named `Map` (`barrel_scan.dart`, fixed).

## Evidence
- **The probe:** on a clone, `utility/mc_test_steps` was split into `:steps_interaction` (11 files) and the rest, both with `package_name = "mc_test_steps"`. Then `bazel test //feature/settings/settings_appearance:bdd_test //utility/mc_test_steps:overlay_steps_test` was run with `--execution_log_json_file`, on `406fc99a` and on `49533ac1` (T-0093).
  - Both pass.
  - `steps_interaction.flutter.kmod` holds 11 libraries; `mc_test_steps.flutter.kmod` holds the other 44 and reads `steps_interaction`'s `.koutline` and `.klib`, not its sources.
  - The suite's entry compile reads no step source.
  - On the new pins each module also gets a `DartOutlineStable` action (T-0093's T1).
- **Where the rules handle a split:** `kernel_library_state.bzl` (`_lib_own_cycle`, "a package split across targets") and `source_set.bzl` (the multi-root file system that serves `<lib_root>/...` from the source tree and `bazel-out`).

## Implications / actions
- A split package's library is its own target, `//<dir>:<file stem>`. Its stem must be unique in the package: the step file names already are, and `tool/gen`'s step index now fails on two steps with one name.
- **Who maps imports to targets:**
  - `mcgen buildgen` maps an import of a split package to that target (`splitPackages` in `buildgen/dart_scan.dart`).
  - Hand-written BUILD files list the targets themselves.
  - `utility/mc_test_steps/BUILD.bazel` and `utility/mc_test_utils/BUILD.bazel` fail at load time when a library file has no entry, or an entry no file.
- **A new step or utility library** needs its BUILD entry, and its importers need it in their deps (`DartImportCheck` says which).
