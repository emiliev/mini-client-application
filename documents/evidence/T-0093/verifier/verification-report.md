# T-0093 Verifier report: rules_dart-v0.44.0 / rules_flutter-v0.49.0

**Verdict: IN PROGRESS** (items are written and committed as they finish)

- **Commit verified:** `49533ac1` (branch `fleet/T-0093-rules-bump-latest`, detached). The engineer's later fix round is not verified here.
- **Baseline:** `origin/main` `de252ecf`, in a separate worktree. Outside `documents/` and `tool/perf` it equals the branch point `8da1b00d`.
- **Method:** every Bazel call ran through `tool/bazelw` with an output base of its own under `/tmp/mc-ob-T-0093-verifier-*`. Every server was shut down afterwards. No wall times or memory are reported.
- **Evidence:** this directory. Home and scratch paths in the logs are replaced with `~` and `<scratch>`.

## Item 1: pins, lock and queue: PASS
- **Commands:**
  - a read-only clone of upstream, then `git show-ref --tags --dereference`;
  - `curl` of both release archives, then `openssl dgst -sha256 -binary | base64`;
  - `diff -rq` of each archive against `git archive <tag> <subdir>`;
  - `tool/rules_fork.sh check` and `status`;
  - `ls -a`, to look for `.bazelrc.user`;
  - `git diff de252ecf HEAD -- MODULE.bazel.lock`.
- **Evidence:** `item1-upstream.txt`, `item1-rules-fork.txt`.
- **Results:**
  - **Commits:** `rules_dart-v0.44.0^{}` is `5bdd71e4f72f…` and `rules_flutter-v0.49.0^{}` is `234c191a826d…`, exactly the two `# rules_fork:` commits. They are still the newest tags upstream.
  - **Archives:** both integrity values and both `strip_prefix` values match. Each archive equals its tag's subdirectory except for one added file, `prebuilt_tools.json`.
  - **Queue and checks:** the queue is empty, and `check` and `status` exit 0. `check` itself says "commit, subdir, url tag not verified: no local clone"; the clone above covers that.
  - **Lock and `.bazelrc.user`:** there is no `.bazelrc.user`. `MODULE.bazel.lock` is unchanged and names no 3.14 version.
  - **`--lockfile_mode=error`:** it passed on every build, test and aquery in this report.

## Item 2: the macOS workaround: PASS (one documentation inaccuracy, D2)
- **Commands:**
  - **Reproduction:** `item2-repro-*.log`. In a scratch worktree of `49533ac1`, the script removed none, one or both settings. For each variant it ran `build --lockfile_mode=off --repo_contents_cache= --disk_cache= //utility/mc_prelude:all` on a fresh output base. The repo contents cache was off, so a cached scanner repository could not hide the failure.
  - **Direct runs:** the fetched scanner was run directly as `dartaotruntime scanner --help`.

| Variant | `dart.toolchain(3.13.5)` | `RULES_DART_TOOLS=source` | Scanner repository | Result |
|---|---|---|---|---|
| none | removed | removed | prebuilt ELF `scanner` + its `dartaotruntime` 3.14.2 | build exit 1: `pub package "hooks": cannot scan its archive: the header scanner failed (exit 137)`; `scanner --help` rc 137 |
| sdk_only | kept | removed | the same prebuilt scanner (same sha256 `c8fae76e…`, runtime 3.14.2) | exit 1: `pub package "coverage": … (exit 137)`; `scanner --help` rc 137 |
| tools_only | removed | kept | compiled from source (`pub_scan.dart` + ELF `scanner`), SDK repo `dart_macos-arm64` version 3.14.2 | exit 1: `pub package "path": … (exit 137)`; 3.14.2 `dartaotruntime scanner --help` rc 137 |
| both | kept | kept | compiled from source, SDK 3.13.5 | build exit 0 (246 actions); 3.13.5 `dartaotruntime scanner --help` rc 0 |

  The claim holds: neither setting works alone, and without both the scanner is killed with exit 137. Each failing build stops at its first pub fetch, which is a different package each time. "Every fetch fails" follows from the scanner itself being killed on `--help`, not from a count of fetches.
- **Built from source:**
  - With both settings, the scanner repository holds `pub_scan.dart`, and the scanner compiled from it. There is no prebuilt `dartaotruntime`.
  - `rules_dart_tools` is the `dart_prebuilt_or_source` hub.
  - No `rules_flutter_tools_3_47_7_darwin-arm64` prebuilt repository is created. In the "none" variant it is.
  - The Dart SDK repository is version 3.13.5: `dart --version` reports 3.13.5, revision `04bcd103…`.
- **One SDK or two?** One. From `aquery` over `deps(tests(//...))` (12,238 actions) and over the sim app (1,971); `aq/branch-test-analysis.txt`, `aq/branch-app-analysis.txt`:
  - **Which SDK the actions use:** every Dart action uses `external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk`, pure-Dart targets included. That covers `DartKernel` (937), `DartKernelLink`, `DartAnalyze`, `DartAnalyzerSummary`, `DartFormat`, `DartImportCheck`, `DartCompile`, `TestRunner` inputs and the rest. For example, `//utility/mc_prelude:mc_prelude`'s `DartKernel` runs `flutter_darwin-arm64/dart-sdk/bin/dartaotruntime`.
  - **That SDK's version:** Flutter 3.47.7's `dart-sdk/version` is 3.13.5, revision `04bcd103…`. That is the same build as rules_dart's pinned 3.13.5 SDK and as `fvm dart --version`.
  - **No 3.14:** no action's command line or inputs contain `3.14` or `3_14` (0 of 12,238 test actions, 0 of 1,971 app actions).
  - **No 3.14.2 repository:** no output base (branch, aquery or cold) has a 3.14.2 repository. The lock names none.
  - **The baseline is the same:** the actions use Flutter's `dart-sdk` there too (`aq/base-test-analysis.txt`).
- **Cold start** (`item2-cold-summary.txt`, `item2-cold-test.log`):
  - **Setup:** a fresh output base, `--repository_cache=<empty dir>` (0 entries before, so the repo contents cache was empty too) and `--disk_cache=`.
  - **Results:**
    - `mod graph --lockfile_mode=error` exits 0.
    - `test --nocache_test_results //utility/mc_prelude:result_test //utility/mc_ds_feedback:feedback_test` exits 0: 2 of 2 pass, one pure-Dart and one Flutter target.
    - The network was available. Everything came from the network: 53,116 repository-cache files afterwards. The scanner was built from source on 3.13.5.
  - **Second machine:** the TL reports CI run 48276833934 green on `49533ac1`, on a clean GitHub macOS arm64 runner.

## Item 3: no code generator in the build (ADR-0019): PASS
- **Commands:**
  - `aquery --output=summary` over the test graph, the sim app and `--config=lint deps(//...)`, piped into `no_generator_in_build.py mnemonics`;
  - gate 13, in the merge gates;
  - a diff of every `rule(` kind and `mnemonic = "…"` string between the old and new pins' source;
  - `git log --grep` over both commit ranges;
  - the `l10n.yaml` probe.
- **Evidence:** `aq/branch-aq-*-summary.txt`, `gates/no_generator.log`, `item3-l10n-probe.txt`.
- **Results:**
  - **Graphs:** 0 generator actions in all three graphs, and gate 13 passes.
  - **Upstream source:** every gate-13 kind and mnemonic still exists at the new pins.
  - **New kinds and identifiers since the old pins:** none of them writes Dart source.
    - Kinds: `_fake_assets_tree` (a test helper), `_on_android` and `rdf_native_assets`.
    - Mnemonics and identifiers: `DartOutlineStable` (an outline copy), `DartKernelBig` (a worker pool) and `RdfNativeAssets` (an Android native-assets manifest).
    - Removed: `RdfStrip`.
  - **Commit history:** no generator-related commit in either range.
  - **Probe:** `feature/creators/creators_search/l10n.yaml` (copied from `l10n.gen.yaml`) fails the guard on all three probes: the file, `//feature/creators/creators_search:_gen_l10n` (`flutter_gen_l10n`), and `FlutterGenL10n: 2`. The guard exits 1. With the file removed it exits 0, and `git status` is clean.

## Item 4: the same tests, really running: PASS
- **Command:** `test --lockfile_mode=error --nocache_test_results --disk_cache= --keep_going //...` on the branch's output base.
  - `--nocache_test_results` re-runs every test.
  - `--disk_cache=` turns off the shared disk cache. That cache is what made the merge-gate run, and the engineer's own `after/test-run-summary.txt`, report "Executed 0 out of 500".
- **Evidence:** `item4-branch-test-uncached.log`, `item4-junit-dirs-*.txt`, `item4-test-labels-branch.txt`, `item4-cases-per-label-branch.txt`.
- **Run:** **Executed 500 out of 500 tests: 500 tests pass**, 0 cached, exit 0.
- **JUnit:** a reader of my own parsed every `bazel-out/*/testlogs` directory (`fastbuild`: 343, `fastbuild-ST-5d9b44f4dbf9`: 157, and the sim configuration: 0). It found 500 labels, none in two directories, and **5,593 cases**: 0 not ok, 0 skipped.
- **Against the baseline:** the baseline (`de252ecf`, its own output base) gives the same 500 targets (`query tests(//...)` identical) and the same 5,593 cases. The sorted list of (label, class, case, status) is byte-identical (sha256 `22451a40…`); it is 1 MB, so the per-label counts are committed instead.

## Item 8: rollback: PASS
- **Commands:** in a scratch clone, `git checkout -B rb de252ecf`, then `git merge --no-ff 49533ac1`, then `git revert -m 1 HEAD`.
- **Evidence:** `item8-rollback.txt`.
- **Result:** `git diff de252ecf HEAD` is 0 lines for the whole tree, `documents/` included. Outside `documents/`, the merge brings and the revert removes exactly `.bazelrc`, `MODULE.bazel`, `third_party/rules_patches/README.md` and `tool/checks/lib/no_generator_in_build.py`.
