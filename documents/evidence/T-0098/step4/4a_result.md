# T-0098 experiment 4a: no `--repo_env=RULES_DART_TOOLS=source` (`dart_version` still 3.13.5)

Tree: `a29397ac` with the `.bazelrc` line (and its comment) removed. Fresh output base, `--repo_contents_cache=`
(F-0093: a cached scanner repository hides the failure); the download cache shared.

- `build //utility/mc_prelude:all`: rc 0; every pub fetch passed (`4a_prelude_fresh.log`).
- The scanner repository `@ai_rules_dart++dart+dart_pub_scanner` is the release's prebuilt one (files dated
  1970, from the archive):

  ```
  scanner:        Mach-O 64-bit dynamically linked shared library arm64
  dartaotruntime: Mach-O 64-bit executable arm64
  $ dartaotruntime --version
  Dart SDK version: 3.14.4 (stable) (Tue Dec 15 00:00:34 2026 -0800) on "macos_arm64"
  $ dartaotruntime scanner --help        -> rc 0
  {"unscannable":"the archive cannot be read"}
  ```
- `test --config=ci //...`: 504 of 504 pass (`4a_test_all.log`). All from the disk cache: in 1.1.0 an AOT
  snapshot tool is prebuilt only for the Dart that built it (3.14.4 in rules_dart's archives, 3.13.7 in
  rules_flutter's), so with Dart 3.13.5 every build tool still compiles from source and every build action
  keeps its key. Only the fetch-time scanner differs.
- `build --config=ci --config=lint //...`: rc 0 (`4a_lint_all.log`).

**Result: the line goes.** Upstream #207 (rules_dart 0.45.0) links the AOT tools as Mach-O snapshots on macOS;
F-0093's exit 137 (an ELF snapshot under Dart 3.14's `dartaotruntime`) no longer occurs on this Mac.
