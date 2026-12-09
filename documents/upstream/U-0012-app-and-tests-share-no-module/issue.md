<!-- U-0012 · repo: Mivr/ai_rules_dart (rules_flutter) · kind: perf (works as designed; the cost, and a question) · severity: S4 -->
# A debug app and the tests over the same libraries share no kernel module

## Summary
- **A `-c dbg` app compiles every library of its closure again,** as `<name>.app_debug[.tracked].flutter.kmod` in `darwin_arm64-dbg`.
- **The `flutter_test` targets over the same libraries** compiled `<name>.flutter.kmod` in the top-level configuration (`fastbuild` by default).
- **No module is shared** between the two, so a developer who runs the tests and builds the simulator app compiles each library twice, and once more after each body edit.

Downstream (144 packages; the sim app is built with `-c dbg`, as the simulator needs a debug app), the app's closure is 167 libraries.
- **Clean:** all 167 are compiled again after a clean `bazel test //...` in the same output base, with 0 identical outputs. That was measured on `rules_dart-v0.38.0`; on `v0.44.0`, `aquery` of the `-c dbg` app shows 201 `DartKernel` actions in `darwin_arm64-dbg`.
- **Edits:** a body edit in a shared library costs 2 module compiles (app and tests) instead of 1.

## Versions
ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), ai_rules_dart `rules_dart-v0.44.0`, Bazel 9.3.0, Flutter 3.47.7, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: `core` (pure Dart) ← `ui` (Flutter) ← a `flutter_application`, with a `dart_test` on `core` and a `flutter_test` on `ui`. One output base, no disk cache:

```
  test           DartKernel for //core and //ui: 3  darwin_arm64-fastbuild core.flutter.kmod; darwin_arm64-fastbuild ui.flutter.kmod; darwin_arm64-fastbuild-ST-5d9b44f4dbf9 core.kmod
  app_fastbuild  DartKernel for //core and //ui: 0
  app_dbg        DartKernel for //core and //ui: 2  darwin_arm64-dbg core.app_debug.tracked.flutter.kmod; darwin_arm64-dbg ui.app_debug.tracked.flutter.kmod
```

- **`fastbuild` app:** it compiles no module; its kernel is whole-program.
- **`-c dbg` app:** it compiles both libraries again.

## Why (the action keys)
For `mc_prelude` downstream, the `-c dbg` app's module compile and the test's differ in:
- **the configuration:** `darwin_arm64-dbg` against `darwin_arm64-fastbuild`, so every output path differs;
- **the output stem:** `.app_debug.tracked.flutter` against `.flutter`. `flutter_kernel_module.bzl` (1136–1141, 1208) gives the application's aspect its own stem "so they never collide with the `flutter_test` aspect's outputs for a library both reach in one configuration";
- **two flags:** `--track-widget-creation` (`track_widget_creation`, default True, as stock `flutter run`) and `--output-env-record` (flavour module sharing).

Everything else is the same: target `flutter`, the patched platform dill, the scheme and the sources.

## Expected and actual
Works as designed: the app's modules are compiled with `--track-widget-creation`, the tests' without. The question for the maintainers: when an app sets `track_widget_creation = False` and its configuration equals the tests' (both `-c dbg`), its module compile is the test's plus `--output-env-record`. Could the two then share one module, with one stem and one output? Users who build the app and run the tests on one machine would compile once.

**Workspace side, for scale.**
- Running the tests with `-c dbg` alone does not help: the stem and `--track-widget-creation` still differ.
- Dropping `-c dbg` from the app build makes the app whole-program (no modules); whether the simulator app rules accept a `fastbuild` app we have not checked.
- So there is nothing to change on our side today; this is a cost to know.
