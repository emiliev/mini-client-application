# F-0093: rules_dart 0.44 / rules_flutter 0.49 on macOS: the pub scanner is killed unless the tools are built from source on Dart 3.13.5

- **Date:** 2026-12-09
- **Author:** crew: Engineer (T-0093)
- **Type:** Library behaviour, Bug root cause
- **Related:** T-0093, T-0091, F-0091, ADR-0020, plan 06 §2.1 and §2.2, upstream draft U-0006

## Summary
- **The symptom.** Moving the pins to `rules_dart-v0.44.0` and `rules_flutter-v0.49.0` makes **every pub fetch fail** on this Mac (macOS 26, arm64): `pub package "mocktail": cannot scan its archive: the header scanner failed (exit 137)`. Exit 137 is SIGKILL; the build gets nowhere.
- **The cause.**
  - The rules compile their pub archive scanner, and their other AOT tools, to `app-aot-elf` snapshots.
  - Since rules_dart 0.40 the default Dart SDK is 3.14.2 (`c52f796b`), and Dart 3.14.2's `dartaotruntime` on macOS is SIGKILLed when it loads an ELF snapshot. Even `scanner --help` exits 137.
  - Dart 3.13.5's runtime runs the same ELF scanner. Stock `dart compile aot-snapshot`, on either version, writes a **Mach-O** snapshot, which runs.
  - The releases now also ship prebuilt `macos-arm64` tool archives (`7cd516db`), and the rules use the prebuilt scanner on any host the table lists, whatever the SDK. That one is a 3.14.2-built ELF snapshot with a 3.14.2 runtime, and it is killed the same way.
  - Only the Mach-O `exe` tools of those archives, such as `kernel_launcher`, run.
- **The fix in our tree**, which needs both lines and restores 0.38's behaviour:
  - `dart.toolchain(dart_version = "3.13.5")` in `MODULE.bazel`. 3.13.5 is Flutter 3.47.7's own Dart, as before.
  - `common --repo_env=RULES_DART_TOOLS=source` in `.bazelrc`: no prebuilt tools, so they are built from source on that SDK, as on 0.38.

  With only the first line, the prebuilt scanner is still used and killed. With only the second, the scanner is compiled by 3.14.2 and killed.
- **Upstream:** draft U-0006. Upstream's CI runs macOS legs, so the trigger may depend on the macOS version or the machine. The evidence is from this Mac only.

## Evidence
`documents/evidence/T-0093/upstream/u0006_macos_scanner_killed.txt`:
- mini-client at the branch head with the two lines removed, on a fresh output base: 6 fetches fail with exit 137.
- `dartaotruntime` 3.14.2 (prebuilt archive) on `scanner --help`: rc 137. On `kernel_link.aot`: rc 137. The archive's Mach-O `kernel_launcher` runs.
- Dart 3.14.2: `dart compile aot-snapshot` writes Mach-O; its `dartaotruntime` runs it (rc 0).
- Dart 3.13.5's `dartaotruntime` on the rules' source-built ELF scanner: rc 0, and it prints a verdict.
- With both lines: `test //...` passes 500 of 500, executed without caches (the T-0093 Verifier's uncached run, the fix round's clean runs, CI run 48276833934 on a clean runner), and gates (a) to (f) pass (task file).

Also learned:
- **The standalone U-0001 workspace did not reproduce it** with the defaults: it never created the scanner repository, so its fetches did not run the scanner. Reproduce on mini-client, or run the scanner directly.
- **`find` does not follow the output base's `external/<repo>` symlinks** (they point into the repository cache). Use `find -L` when reading the rules' source there. A regex for rule names must allow digits (`flutter_gen_l10n`).

## Implications / actions
- Keep both lines until a release ships Mach-O snapshots for macOS, or Dart 3.14's runtime loads ELF ones. At the next bump, remove both lines in a scratch clone and run `tool/bazelw build --repo_contents_cache= //utility/mc_prelude:all` on a fresh output base with an empty repository cache (a cached scanner repository hides the failure; T-0093 Verifier): if it fetches, they can go.
- **What the pin does, and what it does not** (corrected after the T-0093 Verifier, D2): every build action runs on the Dart inside the Flutter SDK (`flutter_darwin-arm64/dart-sdk`, 3.13.5), before and after the bump. That includes pure-Dart targets, `DartKernel` and `DartFormat`; no action uses rules_dart's own SDK repository. The pin decides the host SDK of the repository-phase tools (the pub scanner) and of their source builds. That is why it is needed, and why removing it breaks every fetch, not the tests.
- **The pin is coupled to the Flutter pin.** It must equal the Dart inside the pinned Flutter SDK, or the rules' repository-phase tools run on another Dart than the build (and the default, 3.14.2, is killed on macOS). `tool/checks/T-0093-AC3_dart_matches_flutter.sh` (CI gate 14, a TL merge gate) fails when they differ. It compares rules_dart's resolved Dart SDK, the Flutter SDK's `dart-sdk/version` and the pin. A Flutter bump moves both lines in `MODULE.bazel`.
- For T-0094: what the update changed for tests is plan 06 §2.2. The 56 labels compiled in both test configurations (23 first-party) are unchanged, and the outline copy (`DartOutlineStable`) is new.
