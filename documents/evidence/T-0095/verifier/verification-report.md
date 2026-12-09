# Verification report — T-0095 patch 1: one asset tree for the tests that bundle nothing of their own

- **Verifier:** crew: Verifier (fresh agent, not the implementer), narrow brief (ADR-0015 exception: rules patch)
- **Date:** 2026-12-09
- **Branch / commit verified:** `fleet/T-0095-rules-test-perf-patches` @ `7e2f7317` (contains `origin/main` `7b8921fb`, the baseline). The engineer's later fix round (draft texts, a `.bazelrc` comment, an `aquery` check, a finding) is **not** verified here; the TL says it does not touch the queue patch's functional hunks.
- **Simulator:** none needed, none created.
- **Verdict:** **PASS** for `7e2f7317`. No defect in the build or in test behaviour; four low findings (wrong sentence, weak spot, hygiene of older drafts), listed under "Issues found".

## Method
- Three private exports (`git archive`), each on its own output base, never the worktree:
  - `<scratch>/B` = `7b8921fb` (baseline);
  - `<scratch>/W` = `7e2f7317` as committed (patch + wiring);
  - `<scratch>/U` = `7e2f7317` with the line `common --@rules_flutter//flutter:test_assets=//:test_assets` **deleted from `.bazelrc`** in the private copy (patch in the queue, `//:test_assets` still declared, flag at its default). "Wiring off" below always means this copy.
- Upstream: a fresh read-only clone of `https://github.com/Mivr/ai_rules_dart` at `rules_flutter-v0.49.0` / `rules_dart-v0.44.0`, and the release archives downloaded from the URLs in `MODULE.bazel`.
- Counts come from `--execution_log_json_file` (spawns by mnemonic) and `--build_event_json_file` (test results), with a small counter of my own; not from the console summary.
- B3 flags for every `test //...`: `--build_tests_only --test_tag_filters=-ios_integration,-app //...`, plus `--keep_going --disk_cache= --lockfile_mode=error`; the two clean runs also with `--nocache_test_results`, the edit runs without it (so an executed test is one whose inputs changed).
- Machine: shared, but quiet enough while I ran (a clean `test //...` took 2 to 2.5 minutes). No timing is a result.

## Results per item

### 1. Queue integrity — PASS
| Check | Command | Result |
|---|---|---|
| Queue applies on the pin | `tool/rules_fork.sh check` | exit 0: `ai_rules_flutter: 1 patch(es) apply strictly on pin 234c191a826d`; `ai_rules_dart: queue empty` ([rules_fork-check.txt](rules_fork-check.txt)) |
| Status | `tool/rules_fork.sh status` | exit 0; both: "MODULE.bazel: patches match the queue (names and order)", no fork, no override ([rules_fork-status.txt](rules_fork-status.txt)) |
| Tags are the pinned commits | `git rev-parse` in the fresh clone | `rules_dart-v0.44.0` = `5bdd71e4…`, `rules_flutter-v0.49.0` = `234c191a…`, as in the `# rules_fork:` comments |
| Archive hashes | `curl` the two release URLs, `openssl dgst -sha256 -binary \| base64` | `JImfkQ8a…mN30=` (rules_flutter) and `clUNo0MW…Qy8=` (rules_dart): equal to `integrity` in `MODULE.bazel` |
| Patch on the archive itself | `patch -p1 -F0 --dry-run` in the extracted `rules_flutter-0.49.0/` | exit 0, all 11 files, no fuzz, no offset. The archive equals the tag's `rules_flutter/` tree except `flutter/private/prebuilt_tools.json` (archive only), which the patch does not touch |
| `MODULE.bazel` against `origin/main` | `git diff 7b8921fb 7e2f7317 -- MODULE.bazel` | urls, integrity, strip_prefix, patch_strip, `# rules_fork:` lines unchanged; only the comment block and the one `patches` entry differ |
| Lockfile | `git diff` + the clean `test` run with `--lockfile_mode=error` | `MODULE.bazel.lock` unchanged by the commit; the wired run with `--lockfile_mode=error` succeeded |
| `.bazelrc.user` | `ls`, `git ls-files` | none in the worktree, none in the export; not tracked (only historical evidence copies under `documents/evidence/T-0024`, `T-0090`) |

Code files changed against `origin/main`: `.bazelrc` (+4), `BUILD.bazel` (+15), `MODULE.bazel` (+6 −3), the queue patch and its README; everything else is under `documents/`.

### 2. Off means off — PASS
- Command, in each of B (baseline), U (patch, flag line deleted) and W (patch + wiring), each on its own output base: `aquery 'deps(tests(//...))' --output=text --include_commandline`. Output-base and workspace paths normalised; blocks compared **order-independently** by (mnemonic, target, outputs) (aquery's text order is not stable between servers; a naive `diff` shows reordering only).
- **B against U** ([aquery-baseline-vs-unwired.txt](aquery-baseline-vs-unwired.txt)): 7,259 actions each; none only on one side; **every action's mnemonic, target, inputs, outputs, command line and environment identical**, the 343 `FlutterAssets` command lines and outputs included (all of them, not a sample). Mnemonic counts identical ([baseline](aquery-baseline-mnemonics.txt), [unwired](aquery-unwired-mnemonics.txt)).
  - The only difference: the `ActionKey` of the 343 `RepoMappingManifest` actions of the Flutter tests. I built `//utility/mc_ds_cards:card_test` in all three trees: its `card_test.repo_mapping` is byte-identical (same SHA-256, 6 lines) in B, U and W. So the key changes (the test rule now has an attribute into `@rules_flutter`), the file a test reads does not. Effect: none on test inputs; at most a one-time local action-cache miss for that write action.
- **U against W** ([aquery-unwired-vs-wired.txt](aquery-unwired-vs-wired.txt)): 343 `FlutterAssets` + 343 `FileWrite` (the synthesized `<test>_bundle/pubspec.yaml`) leave; 1 `FlutterAssets` + 1 `FileWrite` of `//:test_assets` arrive. Ignoring the configuration checksum (the flag is part of the configuration; output directories are the same `darwin_arm64-fastbuild`), the only other change is in the 343 `RunfilesTree` actions: `…/<test>_flutter_assets` is replaced by `test_assets_flutter_assets`. Every compile, link, import check, tags extraction and test command line is the same.

### 3. What a test sees — PASS ("identical except `NOTICES.Z`" confirmed)
- **All 343 bundles of the unwired tree** (U, after its clean `test //...`), hashed file by file (SHA-256): exactly 2 distinct trees, used by **181** and **162** tests. Both hold the same 5 files: `AssetManifest.bin`, `FontManifest.json`, `NOTICES.Z`, `shaders/ink_sparkle.frag`, `shaders/stretch_effect.frag`; only `NOTICES.Z` differs.
- **Wired** (W): one tree, `test_assets_flutter_assets`, **byte-identical** to the 162-test tree (all 5 hashes equal).
- **Baseline** (B, `7b8921fb`), six tests of different kinds, own `<test>_flutter_assets` against W's shared tree:

| Test | Kind | Baseline tree | Wired: what differs |
|---|---|---|---|
| `//utility/mc_ds_cards:card_test` | widget test | 181-tree | `NOTICES.Z` only |
| `//feature/discovery/discovery_search:bdd_test` | BDD suite | 162-tree | nothing |
| `//feature/store/store_home:golden_test` | golden suite (one of the E11 16) | 162-tree | nothing |
| `//app/mini_client:store_route_test` | app route test | 181-tree | `NOTICES.Z` only |
| `//utility/mc_ds_media:image_test` | loads fixture images (one of the E11 16) | 181-tree | `NOTICES.Z` only |
| `//utility/mc_fixtures_characters:characters_test` | fixture unit test | 181-tree | `NOTICES.Z` only |

  - Decompressed, the 181-tree's `NOTICES` and the shared one differ by **one added line, `mocktail`** (a package-name line of a licence block); 1,332,429 → 1,332,438 bytes.
- **Runfiles manifests** of the first five, baseline against wired (paths normalised): same entry count; the **only** change is `_main/<pkg>/<test>_flutter_assets` → `_main/test_assets_flutter_assets`; every other entry and its target are identical.
- **How tests get real images and fonts:** not from the bundle (it holds no asset and an empty font manifest, before and after). `mc_test_utils` reads them from runfiles by path: `McFixtureAssetBundle` (`utility/mc_test_utils/lib/src/fixture_assets.dart`) serves `mc_fixtures_media` PNGs from `$TEST_SRCDIR/_main/utility/mc_fixtures_media` (the test's `data = [//utility/mc_fixtures_media:asset_files]`), and `golden.dart` loads the Inter fonts and Material Icons with `FontLoader` from runfiles files. E.g. `image_test`'s manifest lists 96 PNG/font files, `store_home:golden_test`'s 88 (the `mc_ds_theme/assets/fonts/Inter-*.ttf` included). Those entries are unchanged by the patch (previous bullet).
- No product or test code reads `NOTICES` or `LicenseRegistry` (grep over `app/`, `feature/`, `utility/`), so the extra licence name is not observable by a test.

### 4. The exemption is right — PASS (no file lost; one documented, accepted `NOTICES` caveat)
**(a) This repository.** `bazel query` over `kind("flutter_test rule", //...)` (343 targets, macros expanded) in the unwired tree:
- `attr(pubspec, '.+')`: 0; `attr(pubspec_srcs, '\[.+\]')`: 0; `attr(asset_transformers, '\{.+\}')`: 0; `attr(build_name, '.+')`: 0; `attr(build_number, '.+')`: 0. (A bare `'.+'` matches the empty list `[]` of a list attribute; that query gives 343 and is wrong.)
- Native-assets manifest: no `FlutterAssets` command line of the 343 carries `--native-assets-manifest` (aquery of `deps(tests(//...))`, baseline-identical tree).
- So every one of the 343 tests is exempt-free and uses the shared tree, as claimed.

**(b) Fixtures on the release tags** ([scripts/fixtures.sh](scripts/fixtures.sh); a pub workspace, Flutter 3.47.7, the two macOS settings; generated twice in separate directories and output bases: the unpatched release, and the release + queue patch + `//:test_assets` + flag). Each test's tree from `cquery` (`OutputGroupInfo.test_assets`), hashed file by file ([exemption-fixture-trees.txt](exemption-fixture-trees.txt)):

| Fixture | Release: the test's tree | Patched + flag: the test's tree | Lost? |
|---|---|---|---|
| `owna_test`: own `pubspec` naming `assets/a.txt` (`pubspec_srcs`) | own; holds `assets/a.txt` and a non-empty `AssetManifest.bin` | **own**, byte-identical (same hash) | no |
| `tb_test`: no pubspec, depends on `flutter_library` `libb` whose own pubspec declares `assets/b.txt` and a font family (files in its `data`) | own; holds **neither** `b.txt` nor the font (empty manifests, the 2 framework shaders, `NOTICES.Z`) | shared, byte-identical to the release tree | no |
| `libb_test`: no pubspec, `package_name = "libb"`, the same name as its dependency `libb` (the root-name collision case) | own; same 5 files, neither asset nor font | shared, byte-identical | no |
| `tc_test`: no pubspec, depends on `libc`, whose pubspec ships `shaders/red.frag` | own; **no** `red.frag` (only the 2 framework shaders) | shared, byte-identical | no |

- `FlutterAssets` actions: 4 on the release, 2 with the patch (`owna_test` + `//:test_assets`). All 4 tests pass both ways.
- Why nothing could be lost: the rules write a synthesized `pubspec.yaml` (`name: <package_name>`) for a pubspec-less test. The tool (`flutter_assets_tool.dart` `_packageGraph`, around lines 497–580 at the pin) takes the root's dependencies from that pubspec, which names none, so no package's assets, fonts or shaders are reachable. That is already true on the release (a test author who wants a library's assets in the bundle needs a `pubspec`, which keeps its own bundle under the patch). Not a regression; see the related U-0004 draft.

**(c) The condition** (`_owns_bundle_inputs`). What `flutter_bundle` reads at the pin (every `ctx.attr` / `ctx.file(s)` / `getattr` in `flutter_bundle.bzl`, plus `flutter_test.bzl`'s call): `pubspec`, `pubspec_srcs`, `asset_transformers`, `build_name`, `build_number`, the native-assets manifest (all in the condition); `deps`, `pub_packages` / `_hub_packages`, `_bundle_sky_engine`, `package_name` (not in it); `tree_shake_icons` (ignored in debug mode); `flavor` and `data_assets` (never passed by `flutter_test`, so no hook data asset reached a test bundle before either).
- `deps` / `pub_packages` set the package config and the hub's package graph. With a root that depends on nothing they change only `NOTICES` (licences of every package of the config). The patch replaces them with the shared target's: documented in the patch's README section and commit message. Here the shared tree equals the 162-test tree and the other 181 trees are its strict subset (one licence name less, item 3), so no test loses a licence line.
- `package_name` is the synthesized root's name only; the fixture `libb_test` shows it changes nothing in the tree.
- Not covered by the condition and not tested: a pubspec-less test whose `deps` reach a licence-bearing package outside `//:test_assets`' closure would lose that name from its `NOTICES`. No test here has one (2 distinct trees, the shared one the superset); a later dependency could. Low: nothing reads `NOTICES`, and the README says so.

### 5. Invalidation — PASS
All on a warm output base after the clean run, `--disk_cache=`, counts from the exec log and the BEP (`testResult` not cached = executed):

| Edit | Wiring off (U) | Wiring on (W) |
|---|---|---|
| E11 (`tool/perf/edits.py apply E11 1`, a PNG of `mc_fixtures_media`) | 235 spawns: `FlutterAssets` 219, `TestRunner` 16 | **16**: `TestRunner` 16 |
| E11 reverted (`revert E11`), rebuild | 235 (219 + 16) | 16 (16) |
| comment appended to `utility/mc_ds_media/test/image_test.dart` | — | 5: `DartImportCheck`, `DartKernel`, `DartKernelLink`, `FlutterExtractLibraryTags`, `TestRunner`, 1 each; **1 test executed: `//utility/mc_ds_media:image_test`** |
| input of `//:test_assets`: `@pub_deps//:mocktail` removed from its `deps` | — | 344: `FlutterAssets` 1, `TestRunner` **343** (every `flutter_test`) |

- E11: the 16 executed tests are **the same labels** wired and unwired (exec-log `TestRunner` labels and BEP executed set both equal): the 5 feature `golden_test`s, `mc_ds_cards`/`mc_ds_lists`/`mc_ds_media` `golden_test`, `mc_ds_media:image_test`, six `mc_fixtures_*:provider_contract_test`, `mc_fixtures_media:bundled_image_resolver_test` ([wired-E11.counts.json](wired-E11.counts.json), [unwired-E11.counts.json](unwired-E11.counts.json)). U is action-graph-identical to the baseline (item 2), so these are the baseline's 16.
- The shared tree's input edit re-ran all 343 tests that use it (a changed `NOTICES.Z`), so a change to what the tree bundles is not silently cached. All 500 passed in every row.
- Every edit was reverted and the private tree checked byte-equal to the commit afterwards.

### 6. Tests really ran — PASS
- Wired tree, fresh output base, `--nocache_test_results --disk_cache=`: `Executed 500 out of 500 tests: 500 tests pass`, exit 0 ([wired-clean.summary.txt](wired-clean.summary.txt)). BEP: 500 `testSummary` events, all `PASSED`; 500 `testResult` events not cached locally or remotely. Exec log: 500 `TestRunner` spawns, 0 cache hits.
- JUnit (`tool/perf/junit_cases.py collect` on that output base): 5,592 cases in 500 targets, all `pass` ([wired-cases.tsv](wired-cases.tsv)).
  - `compare` wiring off (my run) → wiring on (my run): identical, all pass, exit 0.
  - `compare` the engineer's `counts/base-cases.tsv` (`e48625ee`) → my wired run: identical, all pass, exit 0.
- No golden or other source file changed: no file in the wired export is newer than the archive it was extracted from after the run.
- No test failed, so F-0095 (`discovery_search:bdd_test`) did not reproduce in my two clean runs (each 2 to 2.5 minutes on this machine).

### 7. The counts — clean `test //...` reproduced (E11 below, under item 5)
Measured by me, exec log, no disk cache, 0 cache hits ([unwired-clean.counts.json](unwired-clean.counts.json), [wired-clean.counts.json](wired-clean.counts.json)):

| Mnemonic | Wiring off | Wiring on |
|---|---|---|
| **total** | **3,591** | **3,249** |
| `FlutterAssets` | 343 | **1** (`//:test_assets`) |
| `FlutterExtractLibraryTags` | 343 | 343 |
| `TestRunner` | 500 | 500 |
| `DartKernel` | 818 | 818 |
| `DartImportCheck` | 676 | 676 |
| `DartKernelLink` | 506 | 506 |
| `DartOutlineStable` | 308 | 308 |
| `Genrule` | 86 | 86 |
| `DartCompile` | 6 | 6 |
| tools (`DartModuleCompiler*`, `DartTestRunnerSnapshot`, `FlutterAssetsTool*`) | 5 | 5 |

The engineer's 3,591 → 3,249 and `FlutterAssets` 343 → 1 reproduce exactly; every other mnemonic is equal.

E11 (measured by me, item 5): wiring off 235 (`FlutterAssets` 219, `TestRunner` 16), wiring on 16 (`TestRunner` 16); the same after the revert. Matches the engineer's 235 → 16. **Item 7: PASS.**

### 8. The fork tests are real — PASS
Checkouts: fresh clones of upstream, detached at `rules_flutter-v0.49.0`; "patched" = the U-0007 patch applied with `git am` (file-for-file the queue patch, item 10). Local, uncommitted U-0006 settings in each (as the engineer did): `dart.toolchain(dart_version = "3.13.5")` in `rules_flutter/MODULE.bazel`, `--repo_env=RULES_DART_TOOLS=source` and `--lockfile_mode=update` in its `.bazelrc`. Own output base each.
- **Patched, `//flutter/tests:test_assets_flag_test`:** 4 of 4 pass (`_default`, `_own_tree`, `_shared_rule`, `_shared_tree`).
- **Functional hunk reverted, tests kept** (`if shared != None and not _owns_bundle_inputs(...)` made never true): `_shared_tree` **fails** ("a test the shared tree serves must register no FlutterAssets", "the test must run with the shared tree", "FLUTTER_TEST_ASSETS must name the shared tree"); the other 3 pass ([fork-tests-functional-hunk-reverted.txt](fork-tests-functional-hunk-reverted.txt)).
- **Extra, the adversarial test:** with the exemption dropped (`if shared != None:`, every test takes the shared tree), `_own_tree` **fails** ("a test with a tree of its own must bundle it (Expected "1", but got "0")"). So the test that guards the dangerous case is real too.
  - These two mutants ran on a `git archive` export of the tag (which lacks the `export-ignore`d `tests/` and `e2e/` trees); the 4 analysis tests do not need those.
- **`//flutter/tests:all`, BEP per target** ([release](fork-tests-release.status.txt), [patched](fork-tests-patched.status.txt)): release 1,261 targets: 1,240 PASSED, 21 SKIPPED; patched 1,265: 1,244 PASSED, 21 SKIPPED. The diff of the two status lists is exactly the 4 new `test_assets_flag_test_*` targets (PASSED); every other target has the same status, the same 21 skipped. Matches the engineer's 1,244 / 21.
  - A first attempt on a `git archive` export failed at target-pattern parsing (`no such package 'tests/rules_testing'`, an `export-ignore`d directory); that was my checkout, not the patch, and is why the run above uses real clones.

### 9. Rollback — PASS, with one wrong sentence (low)
- **Patch out of the queue, `.bazelrc` line and `//:test_assets` kept** (private copy: the patch file deleted and its `MODULE.bazel` entry removed):
  - `bazel build //utility/mc_ds_cards:card_test`: exit 2, `ERROR: @rules_flutter//flutter:test_assets :: Error loading option @rules_flutter//flutter:test_assets: no such target '@@ai_rules_flutter+//flutter:test_assets'`. Loud, at option loading, as claimed. `cquery` fails the same way (exit 2).
  - `bazel query //...`: exit 7 (the root `BUILD.bazel`'s `load` of `flutter_test_assets` fails).
  - **But `bazel query //utility/mc_ds_cards:card_test` exits 0**: `query` does not load Starlark options, so "every command fails at option loading" (task log, `.bazelrc` comment "without it Bazel fails: unknown flag") is not exactly true. Harmless for the gates (build, test, cquery and `query //...` all fail), but the sentence is wrong. Low.
- **Patch, line and target all removed**: against `origin/main` `7b8921fb` (`diff -r`, `documents/` excluded), `.bazelrc` and the root `BUILD.bazel` are equal (modulo one trailing newline of my edit); `MODULE.bazel` differs only in the comment block (the queue description and the `# tool/rules_fork.sh export prints the lines to paste here.` placeholder); `third_party/rules_patches/README.md` differs (queue text). No other code file differs. A rollback should restore those two texts too.

### 10. Upstream hygiene — PASS for this task's drafts; low findings in older drafts and cover sheets
**`git am`** (each in its own fresh clone of `https://github.com/Mivr/ai_rules_dart`, detached at the tag; nothing pushed, nothing filed):
- U-0007 on `rules_flutter-v0.49.0`: exit 0; author `Downstream Contributor <noreply@example.invalid>`. The resulting `rules_flutter/` tree is file-for-file equal to the pinned archive + the queue patch (`diff -r`), so the PR patch and the queue patch are the same change.
- U-0008 on `rules_dart-v0.44.0`: exit 0; same neutral author.
- U-0009 on `rules_dart-v0.44.0`: exit 0; same neutral author.

**U-0007 `repro/run.sh`**, each run in its own new, empty directory and own output base (per the TL's note: not one directory for both):
- release: `FlutterAssets` in the graph for 1/2/4/8 tests = 1/2/4/8; 8 executed; 8 trees, 1 distinct content; 8 of 8 pass; exit 0.
- `PATCH=<the draft's patch>`: 1/1/1/1; 1 executed; 1 tree; 8 of 8 pass; exit 0.
- Matches `evidence.md`.

**Grep**
Grep over the 40 files in `U-0004*` … `U-0012*` and every `*.patch` under `documents/upstream/` and `third_party/rules_patches/`:
- Personal paths (`/Users/`, `/home/`, `/private/var`, `/var/folders`, temporary-directory paths): **none**.
- E-mail addresses other than `noreply@example.invalid`: **one**, `noreply@anthropic.com` in a `Co-Authored-By` line of `U-D-retrofit/0001-*.patch` (old draft, not of this task).
- Repository name: **in the three new PR patches and in every `issue.md`, `pr.md`, `repro/run.sh`: none** (and no task, finding or question numbers). It appears in:
  - author lines of older drafts: `U-0001/…0001-*.patch`, `U-D-bdd`, `U-D-injectable`, `U-D-retrofit` (`mini-client fleet <noreply@example.invalid>`), and `U-0003/…0004-*.patch` (`mini-client fleet <fleet@localhost>`, a host-style address);
  - the internal cover sheets `U-0006/README.md`, `U-0007/README.md`, `U-0009/README.md`: "mini-client", task and question numbers. These are our index pages, not the filed text, but the brief's rule covers the folder.
- Host name and user name: none.

## Acceptance criteria (the parts this patch carries)
| AC | Scenario (short) | Evidence | Really asserted? | Result |
|---|---|---|---|---|
| T-0095-AC1 (candidate 1) | root cause, patch, correctness evidence, before/after counts | items 1 to 8 | yes: counts and the JUnit set measured independently; the fork tests fail on both mutants | PASS |
| T-0095-AC4 (U-0007, U-0008, U-0009 part) | draft ready to file, no personal data | item 10 | yes for this task's drafts; see issue 4 for older drafts and cover sheets | PASS (low findings) |

## Test-integrity audit
- Tests deleted, skipped or weakened: none (the repository's test set is 500 targets / 5,592 cases before and after; the fork's set only gains the 4 new tests).
- Lint suppressions added: none in the diff.
- Golden files updated: none.

## Issues found
1. **(low, wrong sentence)** "If the patch leaves the queue while the line stays, every command fails at option loading" (task log) and the `.bazelrc` comment "without it Bazel fails: unknown flag": `bazel query <one target>` exits 0 in that state. `build`, `test`, `cquery` and `query //...` fail loudly (item 9). Reproduce: delete the queue patch and its `MODULE.bazel` entry in a copy, run `tool/bazelw query //utility/mc_ds_cards:card_test`.
2. **(low, weak spot, documented)** The exemption does not cover `NOTICES`: a future pubspec-less test whose `deps` reach a licence-bearing package outside `//:test_assets`' closure would silently lose that name from its `NOTICES`. Today no test does (2 distinct trees before, the shared one is their superset; item 3), nothing reads `NOTICES`, and the patch's README states the behaviour. A cheap guard, if wanted: a check that the shared tree's `NOTICES` contains every test closure's packages.
3. **(low, info)** With the flag off, 343 `RepoMappingManifest` action keys differ from the baseline (the test rule gained an attribute into `@rules_flutter`), though the written `.repo_mapping` files are byte-identical. No effect on test inputs; "the action graph is unchanged" holds for commands, inputs and outputs, not for those 343 keys.
4. **(low, hygiene, mostly not this task)** In the draft folders: author lines naming the repository in older patches (`U-0001`, `U-D-bdd`, `U-D-injectable`, `U-D-retrofit`: `mini-client fleet <noreply@example.invalid>`; `U-0003`: `mini-client fleet <fleet@localhost>`, a host-style address); `noreply@anthropic.com` in `U-D-retrofit`'s `Co-Authored-By`; the cover sheets `U-0006/README.md`, `U-0007/README.md`, `U-0009/README.md` name the repository and internal numbers. Every text meant for filing (`issue.md`, `pr.md`, `repro/run.sh`, the three PR patches) is clean. Already reported by the TL and not repeated here: U-0007's repro over-counts trees when one directory serves both runs.

## Notes for the Tech Lead
- **Measured by me:** clean `test //...` 3,591 (off) → 3,249 (on), `FlutterAssets` 343 → 1, every other mnemonic equal; E11 235 → 16, the same 16 test labels both ways, `FlutterAssets` 219 → 0; comment-only edit of `image_test.dart`: 5 spawns, 1 test; `//:test_assets` input edit: 1 bundle + 343 tests; 500/500 tests executed and passed on a fresh output base with no caches; JUnit 5,592 cases / 500 targets, identical to wiring off and to the engineer's `e48625ee` set; 343 bundles = 2 distinct trees (181 + 162), the shared one byte-identical to the 162-tree, the 181-tree differing only by the line `mocktail` in `NOTICES`; fork `//flutter/tests:all` 1,240 + 21 skipped (release) → 1,244 + 21 skipped (patched).
- **Only read, not measured:** the first-baseline numbers on `e48625ee` (3,878, E01 50, E03 660, E11 393) and the timing share (`FlutterAssets` 12 % of spawn time).
- **Not checked:** timings (yours, A/B); E01 and E03 (controls; not in my brief); the TL merge gates other than `--lockfile_mode=error` and `rules_fork.sh check` (lint, `mc_arch_check`, format, `gen.sh --check`, `ci.sh`); `--config=ci` (`--worker_sandboxing`); a 20-run flake check (no new test target); F-0095's `discovery_search:bdd_test` flake (did not occur in my runs, so nothing to compare against the baseline); the U-0008 and U-0009 repros (only their `git am`); Android; the engineer's fix round on top of `7e2f7317`.
- The repo-side condition holds for all 343 tests today. If a test ever gains a `pubspec`, it silently goes back to its own bundle (correct, but one more `FlutterAssets`); `aquery 'mnemonic("FlutterAssets", deps(tests(//...)))' = 1` is the check that notices.
