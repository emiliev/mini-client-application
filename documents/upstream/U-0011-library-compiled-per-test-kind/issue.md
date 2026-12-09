<!-- U-0011 · repo: Mivr/ai_rules_dart (rules_dart, rules_flutter) · kind: perf · severity: S4 (clean builds), S3 for body edits in shared libraries -->
# A pure-Dart library reached by both a `dart_test` and a `flutter_test` is compiled twice

## Summary
A `dart_library` that a `dart_test` and a `flutter_test` both reach is compiled as two kernel modules:
- `<name>.kmod`, rules_dart's VM module, in the configuration `dart_test`'s rule transition creates;
- `<name>.flutter.kmod`, rules_flutter's module, in the top-level configuration.

Both use the same module compiler, from the same Dart SDK.

In a 144-package repository on `rules_dart-v0.44.0` / `rules_flutter-v0.49.0`, 55 labels are compiled in both test configurations, 23 of them first-party (a second count, with other tooling, gives 56), in a clean `bazel test //...` of 819 `DartKernel` spawns. Every body edit in such a library compiles both modules: a body edit in a core utility runs 2 `DartKernel` spawns where 1 would do.

## Versions
ai_rules_dart `rules_dart-v0.44.0` (`5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f`), ai_rules_flutter `rules_flutter-v0.49.0` (`234c191a826d3967808f4d3dad2a745d0ca479a6`), Bazel 9.3.0, Flutter 3.47.7 / Dart 3.13.5, macOS 26 on Apple silicon.

## Reproduction
`repro/run.sh`: a pure-Dart `core` with a `dart_test`, and a Flutter `ui` over `core` with a `flutter_test`. It runs `bazel test //...` with an execution log and prints the compiles of `//core`:

```
Executed 2 out of 2 tests: 2 tests pass.
== DartKernel spawns of //core: 2
  darwin_arm64-fastbuild  dills: core.flutter.kmod/0.dill, core.flutter.koutline.raw/outline.dill  sha256 f757c04efc283aab
  darwin_arm64-fastbuild-ST-5d9b44f4dbf9  dills: core.kmod/0.dill, core.koutline.raw/outline.dill  sha256 94889d4018172dae
== arguments only in the first: ['flutter', '…/patched-sdk/flutter_patched_sdk/platform_strong.dill', 'org-dartlang-app']
== arguments only in the second: ['vm', '…/dart-sdk/lib/_internal/vm_platform_strong.dill', 'bazel-out/CFG/bin', 'org-dartlang-root', '-Ddart.vm.product=false', '-Ddart.vm.asan=false', '-Ddart.vm.msan=false', '-Ddart.vm.tsan=false', '--check-imports', '--target-label', '//core:core', '--own-package', 'core']
```

## Analysis
- **The second configuration.** `rules_dart/dart/private/dart_test.bzl` (476–482, `cfg = _test_vm_transition` at 536) sets `//dart/private:vm_product` to `False` on every `dart_test`. Its `deps` edge (`executable_defines_transition`) adds the test's defines. A `flutter_test` stays in the top-level configuration; its `deps` take rules_flutter's `defines_transition`.
- **What differs in the compile** (the module params, paths normalised):
  - target `vm` against `flutter`;
  - the SDK summary: the VM platform `vm_platform_strong.dill` against Flutter's patched `platform_strong.dill`;
  - the multi-root scheme and roots (`org-dartlang-root` with `bazel-out/<cfg>/bin` as a root, against `org-dartlang-app`);
  - `-Ddart.vm.product=false` and the three sanitizer defines;
  - `--check-imports` with the target label, on the VM side only.
- **The outputs are not byte-identical.** In the repro and downstream they are the same size, but they differ in every source URI (the scheme) and in what follows from the URI lengths. Comparing the string tables of the dills of the 52 duplicate pairs downstream (the URI scheme and the length byte before each URI normalised):
  - 46 are the same in every string;
  - 6 (all pub packages: `async`, `collection`, `intl`, `material_color_utilities`, `test_api`, `typed_data`) differ further.

  That comparison is evidence, not proof of equal kernels.
- **So neither path mapping nor configuration trimming merges them.** The two actions differ in their command lines and in an input (the platform dill), not only in the output directory. Sharing would take one compile whose output both variants accept:
  - one URI scheme for both;
  - modules compiled against one platform and linked against the other. `dart:core` and the other shared libraries have the same canonical names in both platforms of one SDK, but `dart:ui` exists only in Flutter's.
  - The environment record (`--output-env-record`, `c31cbd36`; `dart.vm.product` recorded only where it is read, `79149042`) is the groundwork for the defines part. The release does not wire it for `dart_test`, and it does not cover the platform or the scheme.

## Proposed change
Changelog: A pure-Dart library that `dart_test` and `flutter_test` both reach compiles once

For a library whose closure imports no Flutter library, compile one module that both test kinds link:
- one multi-root scheme;
- the defines fixed up through the environment record, as the debug-app flavours do (`68af96b8`);
- against one platform, after checking that the library references nothing outside the libraries both platforms share.

We cannot judge the platform question from outside, so this is an issue without a patch.

**Cost today, for scale.** 55 of 819 `DartKernel` spawns in a clean test build (7 %). One extra compile per body edit in a shared library. Downstream that is the core utilities, whose body edits re-run 300 or more tests, so the extra compile is small next to the test runs.
