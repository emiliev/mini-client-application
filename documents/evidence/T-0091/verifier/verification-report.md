# T-0091 Verifier report: rules move to `rules_dart-v0.38.0` / `rules_flutter-v0.42.0`

**Verdict: PASS, with two defects to fix or accept.** Neither breaks what this merge ships. One is a guard gap: the move brings back a silent path for a code generator in the build. The other is a gap in the evidence: gate (a) was weaker than the handoff says.

- **Code under test:** `1a84bdad` (branch `fleet/T-0091-rules-migration`), checked out detached.
- **Baseline:** `f6a8cf2a` (old pins), in a second worktree.
- **Verifier:** narrow Opus Verifier, ADR-0015 rules exception, 2026-12-04.
- **Bazel:** only through `tool/bazelw`, on the verifier's own output bases. Every server was shut down at the end.
- **Simulator:** `mc-T-0091-verifier`, created and deleted three times. No other simulator was used.
- **Logs:** all evidence files are in this directory. Counts, names and exit codes only; no timings.

## 1. Pins, lock and queue: PASS
- **Upstream tags** (`item1-upstream.log`): a read-only clone of `Mivr/ai_rules_dart` (`git -c credential.helper= clone`) gives these commits:
  - `rules_dart-v0.38.0` is `54e90085534562902d88a02af0ce07f019740198`;
  - `rules_flutter-v0.42.0` is `9330ed6eb02f9671da6d0de656fd20d92e2eb858`.
  - Both equal the `# rules_fork:` commits in `MODULE.bazel`.
- **The archives:** I downloaded both release archives.
  - Their SHA-256 matches the pinned `integrity`.
  - Each unpacks to its `strip_prefix` directory, and the content equals `git archive <tag> <subdir>` except for one file: the release-built `*/private/prebuilt_tools.json`. It lists Linux and Windows tools only, as plan 06 row 16 says.
  - `rules_flutter-v0.42.0` is an ancestor of `rules_dart-v0.38.0`.
- **Pins and queue** (`item1-pins.log`):
  - `MODULE.bazel` has exactly two `archive_override`s, on those URLs, with empty `patches`.
  - `third_party/rules_patches/` holds only the README and the two `BUILD.bazel` files.
  - `tool/rules_fork.sh check` exits 0 (queue empty, OK, for both modules), and so does `status` ("patches match the queue").
  - There is no `.bazelrc.user`.
- **Lock:** `test --lockfile_mode=error //...` on a fresh output base passed, and `MODULE.bazel.lock` was not modified (`item3-branch-test-summary.log`). Every later `--lockfile_mode=error` build in this report passed too.
- **Note:** upstream already has `rules_dart-v0.39.0` and `rules_flutter-v0.43.0`. The task said not to chase them, so this is not a defect, but the move is no longer to the latest release.

## 2. No code generator in the build (ADR-0019): PASS for the merged tree; guard gap = defect D1
- **aquery** (`item2-aquery.log`):
  - B1 `deps(//app/mini_client:mini_client_ios) --config=sim`: 1,609 actions;
  - B3 `deps(tests(//...))` with the analyze and format output groups: 11,285 actions;
  - B4 `deps(//...) --config=lint`: 11,499 actions.
  - None of the three has a generator mnemonic. Every mnemonic per build is listed in the log.
  - `build_runner/*.dart` and `freezed*` show up only as inputs: they are sources of the rules' own hook-runner and asset-tool compiles, and our committed `*.freezed.dart` files. No action runs them.
- **Static** (`item2-static.log`):
  - No tracked `l10n.yaml` exists.
  - No BUILD, `.bzl` or `MODULE.bazel` names `dart_build_runner`, `flutter_gen_l10n`, `gen_l10n` or `dart_codegen`. The one `build_runner` hit is a comment in `REPO.bazel`.
  - The bricks ship `l10n.gen.yaml`, not `l10n.yaml`.
  - `bazel query` for generator rule kinds and `_gen_l10n` / `_l10n` targets over `//...` returns 0 targets.
- **Guard probe** (`item2-l10n-probe.log`): I copied `feature/creators/creators_search/l10n.gen.yaml` to `l10n.yaml` in the same package. Results:
  - `build --lockfile_mode=error` of the library: exit 0. The lock does not change, even under `--lockfile_mode=update`.
  - `aquery` now shows a **`FlutterGenL10n`** action, "Generating the localizations of `//feature/creators/creators_search:_gen_l10n`", plus new targets `:_gen_l10n` and `:_l10n`. That is gen-l10n back inside Bazel, and the committed copies drop out of `srcs` (upstream README).
  - The package's 4 tests under `--config=ci`, uncached: pass.
  - `tool/gen.sh --check`: exit 0. `mcgen check` and `gen --check`: exit 0. `ci.sh` gate 7 (l10n_check): PASS. Gate 6 (mcgen and the wire/buildgen checks): PASS.
  - **Only `ci.sh` gate 12, the T-0091 pubspec check, fails.** It fails by accident: the rules' synthesised `//feature/creators/creators_search:_l10n` is a `flutter_library` without the package's pubspec in `data`. The message tells you to add `pubspec.yaml` to a target nobody can edit, and does not mention a generator.
  - After I restored the tree, there were 0 generator mnemonics and a clean tree.
  - **This is defect D1.**

## 3. The same tests, really running: PASS; the handoff's counts are wrong = defect D2
- **Run:** `test --lockfile_mode=error --keep_going --nocache_test_results --disk_cache= //...` on a **fresh output base**. With no disk cache and no action cache, every action, including the rules' exec tools built from source, ran from scratch. Only the repository cache was warm.
  - Result: **Executed 500 out of 500 tests: 500 tests pass**, exit 0.
- **Targets:** `query tests(//...)` gives 500 on the branch and 500 on the baseline, with 0 differing lines.
- **JUnit cases:** I read them from **every** `bazel-out/<config>/testlogs`. Pure-Dart tests land in a transition configuration (`darwin_arm64-fastbuild-ST-*`), not in `darwin_arm64-fastbuild`.
  - The branch and the baseline both have **5,593** (target, case name) pairs, with 0 differing lines.
  - All 5,593 pass on the branch, uncached. None is skipped.
  - Lists: `item3-branch-junit-cases.tsv.gz`, `item3-base-junit-cases.tsv.gz`; summary in `item3-tests-compare.txt`.
- **Defect D2:** the engineer's "500 targets and 4,568 cases" are the 343 targets in `darwin_arm64-fastbuild` only. Their case list holds **0** `architecture_test` lines. The 157 targets in the transition configuration, with 1,025 cases, were never compared at case level. Those 157 include **every test whose source this branch changed**: the 84 `architecture_test`s, the trivia contract test, `l10n_check:workspace_gate_test` and `bundled_config_test`. My comparison closes the gap: the 84 `architecture_test`s have 258 cases before and 258 after, and the other changed tests have equal counts too.
- **Seeded violations** (`item3-seeded-violations.log`), each run `--nocache_test_results` and then restored:

  | Test | Seed | Result |
  |---|---|---|
  | `characters_list:architecture_test` | the barrel exports `comic_id.dart` without `show` | **FAILED** ("... exports without show") |
  | `mc_config:bundled_config_test` | `dev.json` `latencyMs` 250 → 300 | **FAILED** (expected 0.25 s, actual 0.3 s) |
  | `trivia_quiz:outline_matches_contract_test` | CONTRACT.md row E1 score 150 → 151 | **FAILED** (row E1 differs) |
  | `l10n_check:workspace_gate_test` | a German key removed from `store_home` | **FAILED** ("store_home: locale de is missing key storeHomeBanners") |

  - Before and after the seeds, the control runs pass 4 of 4, and the tree is clean.
  - An earlier seed in `creators_list` did not fail the gate test, because that test's `data` lists only 12 of the 85 ARB sets. This was already so on the baseline, not a T-0091 change; `ci.sh` gate 7 (`l10n_check` over the whole root) covers the rest. Noted as observation O1.

## 4. Goldens: PASS
- **Files** (`item4-goldens-git.log`): `git diff f6a8cf2a HEAD -- . ':!documents'` has 0 golden, PNG, JPG, WebP, TTF or OTF changes and 0 binary changes. There are 824 golden PNGs on both sides.
- **Tests** (`item4-goldens-tests.log`): all 18 golden test targets passed in the uncached run. Every package with golden PNGs (18 of them) has a golden target.

## 5. Assets and fonts in the app: PASS
- **Builds:** I built the `--config=sim` app on the branch for env dev, e2e and perf, and on the baseline for dev. All exit 0 under `--lockfile_mode=error`.
- **The branch's dev bundle** (`item5-bundles.log`, file lists `item5-files-*.txt`):
  - all **72** `mc_fixtures_media` images (72 in git; none missing);
  - the four Inter files, and `fonts/MaterialIcons-Regular.otf`;
  - the shaders.
- **Branch against baseline:** 87 files each. Every PNG, TTF and OTF is byte-identical (77 files, one combined hash). Files on one side only:
  - `AssetManifest.bin.json` is only in the baseline. Stock 3.47.7 does not write it, and the engine reads `AssetManifest.bin`. Fine.
  - `NativeAssetsManifest.json` is only in the branch. Stock writes it. Fine.
  - Files whose bytes differ: `AssetManifest.bin`, `FontManifest.json`, `NOTICES.Z` (exempt, delta 14) and `kernel_blob.bin` (new compiler, not an oracle).
  - The `.ipa` outside `flutter_assets` has the same file names.
- **Against stock:** I decoded `AssetManifest.bin` (StandardMessageCodec) and `FontManifest.json` and compared them with my own `fvm flutter build bundle` of `app/mini_client`, run in a scratch clone of the branch with `tool/bazel/config/<env>.json` as `assets/app_config.json`.
  - **AssetManifest:** IDENTICAL for dev, e2e and perf, 77 keys, entry for entry (key, then asset and dpr lists).
  - **FontManifest:** IDENTICAL for all three.
  - The only file stock has and Bazel lacks is `.last_build_id`.
  - **I agree that "equals stock Flutter" holds, key by key.**
  - Against the baseline, the keys differ in exactly two ways:
    - the 24 `2.0x/` and 24 `3.0x/` variants are now keys of their own, as in stock;
    - the MaterialIcons and two shader keys are gone from the manifest, as in stock. The files are still bundled.
  - FontManifest has the same families and entries as a set. Only the order changed (MaterialIcons first, as in stock).
- **`app_config.json`:** byte-identical to `tool/bazel/config/<env>.json` for dev, e2e and perf (`env` = dev, e2e, perf), and dev is identical to the baseline's.
  - Probe (`item5-ide-copy-probe.log`): a stale git-ignored `app/mini_client/assets/app_config.json` with env e2e, which `tool/ide_sync` writes, does not leak into a Bazel dev build. The bundled env is dev.
- **Pubspec check** (`item5-pubspec-check.log`):
  - On the real tree: PASS, 118 libraries checked.
  - Probe 1 (`creators_search` without its pubspec): exit 1, `MISSING //feature/creators/creators_search:creators_search`.
  - Probe 2 (`mc_ds_lists` listing `//utility/mc_ds_media:pubspec.yaml`): exit 1, `WRONG //utility/mc_ds_lists:mc_ds_lists (lists //utility/mc_ds_media:pubspec.yaml ...)`.
  - Both at once: both named.
  - The tree was clean after each probe.
  - Only four pubspecs declare assets or fonts (the two apps, `mc_ds_theme`, `mc_fixtures_media`), and all are covered.
- **On the simulator** (`item5-sim-boot.log`, `item5-sim-routes.log`, `simctl list` before and after: IDENTICAL each time):
  - The Bazel-built branch app (dev) installs, launches and is still running after 15 s.
  - `sim-1-home.png`: home in Inter (regular and 500/600/700 weights) and `Config: env=dev`.
  - `simctl openurl` shows an iOS "Open in?" prompt that cannot be accepted without UI automation. So I navigated with cold launches carrying Flutter's `--route` launch argument:
    - `sim-route-characters.png`: the characters list, with images;
    - `sim-route-catalogue.png`: the catalogue screen;
    - `sim-route-characters-powers_360008.png`: the generated `characters_powers` flow at its catalogue location.
  - That flow shows "Power not found". The **baseline app shows the same** (`sim-base-route-characters-powers_360008.png`), so it is not this change. Observation O2.

## 6. Generated modules and tools: PASS
- **The checks** (`item6-7-gates.log`, from the TL-gates run): all exit 0:
  - `tool/gen.sh --check --all`;
  - `mcgen gen --check` for every module (`gencheck`);
  - `wire --check`, `buildgen --check`, `check --all`, `fixtures --check`, `spec lint --all`;
  - `T-0065-AC5_gates.sh`.
- **Throwaway module** (`item6-probe-module.log`): `feature/creators/creators_zzprobe`, a renamed copy of `creators_search`'s spec, plus a workspace line in the root `pubspec.yaml`.
  - `spec lint`, `gen` (with analysis), `wire`, `buildgen`, `pub get --offline` and `tool/gen.sh` all exit 0.
  - Its library has the new shape: `data = ["pubspec.yaml"]`.
  - The pubspec check passes with 119 libraries.
  - `build --config=lint` exits 0. Its 4 tests (`architecture_test`, `bdd_test`, `contract_test`, `flow_scope_test`) pass uncached.
  - 0 generator mnemonics.
  - The `--check`s pass with it present.
  - I removed it and restored the wiring files: the tree is clean, `wire --check` and `buildgen --check` exit 0, and `build --lockfile_mode=error` exits 0.

## 7. The gates themselves: PASS
- **`tool/checks/tl_merge_gates.sh`:** all 19 gates EXIT 0, "dirty files: 0", tl_merge_gates EXIT 0. My evidence directory was moved out of the tree for the run, so that the dirty check saw the branch alone. The test gate reused my uncached results ("Executed 0 out of 500": all cached from the uncached run of item 3).
- **`tool/ci/ci.sh`:** all 12 gates PASS, exit 0, and the tree is clean afterwards.
  - Gate 6 runs the mcgen tests with `--exclude-tags generators` (481 tests pass).
  - No gate log names a build_runner or gen-l10n run, and the aquery of item 2 covers what gates 2, 3 and 10 build.

## 8. Rollback: PASS
- In a scratch clone (`item8-rollback.log`): `git merge --no-ff 1a84bdad` onto `f6a8cf2a`, then `git revert -m 1`.
- `git diff f6a8cf2a HEAD -- . ':!documents'` is empty, and so is the diff including `documents/`.
- Patch `0004` returns to the queue.

## Defects (by severity)

**D1 (medium): nothing deliberate guards against gen-l10n coming back into Bazel.** A single `l10n.yaml` in any workspace member silently adds a `FlutterGenL10n` action, which breaks ADR-0019 and its Amendment 1. The committed l10n files then drop out of `srcs`.
- **What catches it:** neither the lock (`--lockfile_mode=error` stays green, and the lock does not change), nor `tool/gen.sh --check`, nor the mcgen checks, nor `l10n_check`, nor the package's tests.
- **What does catch it:** only the T-0091 pubspec check, and only by accident: the synthesised `:_l10n` library lacks the pubspec in `data`. Its message is misleading, and the check would stop catching it if upstream ever adds the pubspec to that library.
- The engineer's gate (d) ("aquery shows no generator") is a one-off check, not a gate.
- **Reproduction:**
  1. Run `cp feature/creators/creators_search/l10n.gen.yaml feature/creators/creators_search/l10n.yaml`.
  2. Run `tool/bazelw build --lockfile_mode=error //feature/creators/creators_search:creators_search`: exit 0.
  3. Run `tool/bazelw aquery 'deps(//feature/creators/creators_search:creators_search)'`: a `FlutterGenL10n` action.
  4. `tool/gen.sh --check feature/creators/creators_search`: exit 0. `tool/ci/ci.sh --only 7`: PASS.
- **Suggested fix:** an explicit check in `ci.sh` and the TL gates. For example, `git ls-files '*l10n.yaml'` must be empty, and/or `bazel query 'attr(name, "_gen_l10n$", //...)'` must be empty, with a message that names ADR-0019.

**D2 (low, evidence): gate (a)'s case comparison left out the 157 transition-configuration targets.** The task Outcome, F-0091 and `T-0091-AC3_gates_a_c_compare.txt` say "500 targets and 4,568 JUnit cases identical". The case list behind it covers 343 targets, and none of them is a test whose source changed. The property itself holds: I measured 5,593 cases, equal on both sides, all passing (item 3).
- **Reproduction:** `cat documents/evidence/T-0091/after/junit-cases.part-* | cut -f1 | sort -u | wc -l` gives 343, and `grep -c architecture_test` gives 0. Then `find <output base>/execroot/_main/bazel-out -path '*testlogs*' -name test.xml` finds 157 files under `darwin_arm64-fastbuild-ST-*`.
- **Fix:** correct the counts in the docs, and read every `bazel-out/*/testlogs` in whatever script collects cases.

## Observations (not defects of this change)
- **O1:** `//tool/l10n_check:workspace_gate_test` reads 12 of the 85 ARB sets. The same on the baseline. `ci.sh` gate 7 checks all of them.
- **O2:** the catalogue's `characters_powers` location (`/characters-powers/360008`) opens "Power not found" in the dev app, on the baseline as on the branch.
- **O3:** newer upstream releases (`rules_dart-v0.39.0`, `rules_flutter-v0.43.0`) exist already (plan 06 M5).
- **Clean machine:**
  - All actions, including the macOS exec tools built from source (no prebuilt tools for macOS), ran without any disk or action cache.
  - Not tested: a cold repository cache, which means downloading the Flutter SDK, the engine and the pub archives. A cold pub cache was not tested either: the TL gates and the local `ci.sh` use `pub get --offline`, and CI uses online `pub get`.
  - The lock is 1,600 lines. Nothing I saw grows with the tree except the pubspec-in-`data` rule, which `buildgen` writes and gate 12 checks.

## Not checked
- A cold repository cache or pub cache, and the CI run itself (gate g; the TL pushes).
- Android (deferred, Q-009).
- Profile and release builds (`FlutterKernelCompile`).
- The iOS e2e suite: the engineer ran it with `flutter drive`, which uses stock builds, not the Bazel app. I did not re-run it.
- Tapping inside the catalogue screen: I opened the generated flow by route instead, with no UI automation.
- Action counts against the engineer's B1 to B4 numbers: mine are aquery totals, a different measure.
- The 20-run flake check.
- Upstream drafts U-0001 to U-0003.
