# T-0093 Verifier report: rules_dart-v0.44.0 / rules_flutter-v0.49.0

**Verdict: PASS.**
- The rules bump and its two macOS settings hold on every item I could check.
- The defects are documentation and evidence defects, all low (D1 to D3). None of them is in the build.
- One part of item 5 was not checked: the characters screen on the Bazel-built app (see "Not checked").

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

## Item 5: goldens, assets and fonts: PASS (the characters screen was not checked on the Bazel-built app)
- **Goldens:**
  - `git diff --name-only de252ecf 49533ac1 -- . ':!documents'` lists 4 files and no image; no golden changed.
  - All 18 `golden_test` targets PASSED in the uncached run of item 4 (`item5-golden-uncached.txt`).
- **The Bazel app bundle against the baseline:**
  - The sim app `mini_client_ios.ipa` was built with `--config=sim`, on the branch (merge gates) and on the baseline (`--lockfile_mode=error`).
  - Its `flutter_assets` matches the baseline's file for file: 87 files, sha256 lists identical (`item5-flutter-assets-sha256-*.txt`). `kernel_blob.bin`, `App.framework/App` (sha256 `9a851d96…` in both), `AssetManifest.bin` and `FontManifest.json` are included.
  - Contents: **72** `packages/mc_fixtures_media/` images, Inter Regular, Medium, SemiBold and Bold, and `fonts/MaterialIcons-Regular.otf`.
- **Against stock Flutter:**
  - Stock `fvm flutter build bundle` of `app/mini_client` (dev `app_config.json`, in a scratch worktree, cleaned afterwards) produced `AssetManifest.bin` (14,536 bytes), `FontManifest.json` (424 bytes) and `assets/app_config.json`. All three are **byte-identical** to the Bazel app's (`item5-stock-bundle.txt`).
  - Of the 83 shared asset files (kernel, snapshots and NOTICES left out), only the two `shaders/*.frag` differ. Stock bundles for the host and the app is an iOS build, so the shaders differ, and they are identical between the baseline and the branch app.
  - Stock alone has `.last_build_id`.
- **Boot:**
  - On my own simulator `mc-T-0093-verifier` (iPhone 17 Pro, iOS 26.2), created and deleted by the script, the branch's Bazel-built app installed, launched and was still running afterwards.
  - It shows home with Inter in all four weights and `Config: env=dev` (`item5-boot-home.png`).
  - `simctl openurl miniclient://app/characters` raised the system "Open in Mini Client?" dialog (`item5-boot-deeplink-dialog.png`). This machine has no tool that taps a headless simulator (no `idb`), so the characters list was not reached on the Bazel app.
  - The images it would show are the 72 byte-identical files above.
  - `simctl list devices` before and after is identical, and my simulator is in neither (`item5-simctl-list-*.txt`). No other simulator was touched.

## Item 6: what changed for tests: PASS (the claims are confirmed, one wording is wrong: D1)
- **Command:** `aquery --output_groups=+dart_analyze,+dart_format 'deps(tests(//...))' --output=text|summary`, on the baseline and the branch, each on its own output base.
- **Evidence:** `aq/*`, `item6-mnemonic-diff.txt`.
- **Totals:** 11,804 → 12,238 actions in the test graph, 1,657 → 1,971 in the app graph and 12,021 → 12,478 in the lint graph. These match the engineer's.
- **`DartOutlineStable`: 0 → 421**, confirmed:
  - 234 in `fastbuild`, 93 in `fastbuild-ST-5d9b44f4dbf9`, and 47 + 47 in the two exec configurations;
  - 302 in the app graph.
  - `DartKernel` goes 934 → 937 and `DartKernelLink` 504 → 506.
- **Libraries compiled twice:** 71 labels have a `DartKernel` action in more than one configuration, and the 71 labels are identical between the baseline and the branch. But the 71 counts the exec configurations too:
  - **56 labels compile in both test configurations** (`fastbuild` and `fastbuild-ST-…`), of which **23 are first-party**;
  - the other 15 are external packages compiled in a target and an exec configuration.
  - Breakdown in `aq/*-kernel-multi-config.txt`.
- **Body-only edit:**
  - **Method:** `utility/mc_prelude` `Result.fromAction`: `return success(func());` became `final value = func(); return success(value);`. After a warm run, `test //... --disk_cache=` ran with `--execution_log_json_file`; spawns were counted by mnemonic. The edit was reverted and `git status` is clean (`edit/`).

| | Baseline `de252ecf` | Branch `49533ac1` |
|---|---|---|
| `DartKernel` executed | 2 (`//utility/mc_prelude:mc_prelude`, once per test configuration) | 2 (the same) |
| `DartOutlineStable` executed | n/a | 0 (cache hit: the outline did not change) |
| `DartKernelLink` executed | 331 | 331 |
| tests re-run | 323 of 500 | 323 of 500 (the same 323 labels) |
| other | `DartAnalyze` 1, `DartAnalyzerSummary` 2, `DartFormat` 1, `DartImportCheck` 2 | the same |

  For this edit the new outline copy changes nothing. The baseline already stops kernel recompilation at the edited library. The 323 re-run tests come from relinking (`DartKernelLink`) and from the test actions depending on the linked kernel. That is input for T-0094, not a regression.

## Item 7: generated modules and gates: PASS
- **Merge gates:** `MC_TL_OUTPUT_BASE=/tmp/mc-ob-T-0093-verifier-branch tool/checks/tl_merge_gates.sh <dir>` (`gates/`) passed all 20 gates with overall rc 0 and 0 dirty files:
  - `fork`, `rootpubget`, `gen_check_all` (`tool/gen.sh --check --all`), `test`, `lint`, `arch`, `sim`, `format`, `provenance`, `pubspec_data` and `no_generator`;
  - `mcgen_gates` (`**PASS T-0065-AC5**`), `perf_unittest` and `loc_tests`;
  - the `mcgen` checks `wire --check`, `buildgen --check`, `check --all`, `spec lint --all`, `fixtures --check` and `gen --check` over every module.
- **Note on that run:** its `test` step said "Executed 0 out of 500": the shared disk cache answered it. Item 4 is the uncached run.
- **CI locally:** `MC_BAZEL_STARTUP=--output_base=… tool/ci/ci.sh` passed **13/13** with exit 0 (`ci-local/`).

## Item 8: rollback: PASS
- **Commands:** in a scratch clone, `git checkout -B rb de252ecf`, then `git merge --no-ff 49533ac1`, then `git revert -m 1 HEAD`.
- **Evidence:** `item8-rollback.txt`.
- **Result:** `git diff de252ecf HEAD` is 0 lines for the whole tree, `documents/` included. Outside `documents/`, the merge brings and the revert removes exactly `.bazelrc`, `MODULE.bazel`, `third_party/rules_patches/README.md` and `tool/checks/lib/no_generator_in_build.py`.

## Defects (by severity; none in the build)
1. **D1 (low, documentation).** The T-0093 task file's Outcome says "The same 71 first-party libraries compile in both test configurations", and the brief repeats it as "71 libraries compile twice across the two test configurations". That is not what the 71 counts.
   - **Reproduce:** `python3 -I multi.py <aquery text of deps(tests(//...))>` (the grouping is in `aq/branch-kernel-multi-config.txt`).
   - **What the 71 are:** labels with `DartKernel` in more than one configuration, exec configurations included.
   - **In both test configurations:** 56 labels, of which 23 are first-party. The engineer's own `after/kernel-summary.txt` states the 71 correctly; only the Outcome sentence is wrong.
   - **Why it matters:** T-0094 starts from this number.
2. **D2 (low, documentation).** F-0093 says: "The pinned 3.13.5 also keeps the SDK of the pure-Dart tests and of `dart_format` unchanged." This is not what the action graph shows.
   - **What the graph shows:** every Dart action runs on Flutter's SDK, `ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk` (3.13.5), pure-Dart targets and `DartFormat` included, before and after the bump. No action uses rules_dart's own SDK repository (`ai_rules_dart++dart+dart_macos-arm64`).
   - **Reproduce:** in `aq/branch-test-analysis.txt`, the per-mnemonic SDK repositories, for example `DartKernel` and `DartFormat`.
   - **What the pin does:** it decides the host SDK of the repository-phase tools (the pub scanner) and of their source builds; that is why it is needed. This is consistent with item 2.
   - **Limit:** I could not aquery a graph without the pin, because its fetch fails. So "unchanged" is true but for a different reason than stated.
3. **D3 (low, evidence).** The engineer's evidence for "`test //...` passed 500 of 500" with the new rules does not show a test run.
   - **What the files show:** `after/test-run-summary.txt` and `gates/test.log` both say "Executed 0 out of 500". The results came from the shared disk cache `~/.cache/mc-bazel/disk`.
   - **What closes it:** my uncached run (item 4: 500 of 500 executed and passed) and the green CI run on a clean runner. Future rules bumps should record a `--nocache_test_results --disk_cache=` run.

## Clean machine and CI
- **Cold start:** from an empty repository cache and a fresh output base, module resolution and one Dart plus one Flutter test pass (item 2). The tools are built from source on 3.13.5 with nothing taken from this Mac's caches; 53,116 repository-cache files were downloaded.
- **CI:** the TL reports CI run 48276833934 green on `49533ac1`, on a GitHub macOS arm64 runner. That is a second machine on which the workaround holds.
- **The kill on another host:** whether the 3.14.2 ELF kill also happens on CI's macOS version, without the two settings, was not tested. The settings are in `.bazelrc` and `MODULE.bazel`, so CI uses them too.
- **Removing the settings later:** both settings must go together, and only when a release's macOS tools run. F-0093's re-check recipe (remove both, build on a fresh output base) is right, and it needs `--repo_contents_cache=` or an empty repository cache. Otherwise a cached scanner repository can hide the failure.

## Not checked
- **The characters list on the Bazel-built app:** the deep link raises a system confirmation dialog, and no headless tap tool is installed. The home screen is shown; the list's images are byte-identical to the baseline's.
- **Other environments' bundles:** e2e and perf (`app_config.json`) were not compared; only dev was.
- **The e2e suite:** I did not run it. The engineer's run was 24/24, and it is outside this verifier's brief.
- **The engineer's fix round on top of `49533ac1`.**
- **Without the settings on CI's runner:** whether the scanner kill reproduces there (see above).
- **Android:** deferred (Q-009).
