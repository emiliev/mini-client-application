# T-0098: Bump the rules to the next upstream release; second profiling round (tests and analyzer)

| Field | Value |
|---|---|
| Status | In Progress: Part 1 (the bump) dispatched 2026-12-19 to `rules_dart-v1.1.0` and `rules_flutter-v1.1.0`; the timed windows of Parts 2 and 3 follow on mains power |
| Owner | crew: Engineer (Opus, worktree) for the bump, the counts and the parity check; the TL for the timed windows |
| Verification | ADR-0015: `/code-review`, one fix round, the TL merge gates; a narrow Verifier if any queue patch remains or is added (ADR-0015's exception for rules patches) |
| Branch | `fleet/T-0098-rules-bump` |
| Created | 2026-12-13 |
| Updated | 2026-12-19 |
| Depends on | the upstream release (checked at every session start: `https://api.github.com/repos/SimpleSoftwareOrg/ai_rules_dart/releases`) |
| Related | [ADR-0020](../adr/0020-rules-monorepo-release-pins.md) (the pins), [T-0093](T-0093-rules-bump-latest.md) (the last bump), [F-0097](../findings/F-0097-test-build-timings.md) (test timings), [F-0100](../findings/F-0100-bazel-analyzer-against-flutter-analyze.md) (analyzer timings), [upstream index](../upstream/README.md), P-146, P-150 |

## Goal
The PO, 2026-12-12: "all patches have been addressed, we're looking for a new release version to have the next set of profiling done." Every report this project filed is fixed or answered on upstream `main` (state on 2026-12-13); none of the fixes after `rules_dart-v0.44.0` is released. When the release appears: take it, remove what we carry in its place, and measure tests and lint again on the released rules.

## Scope
- **In:** the pins; the patch queue; the `.bazelrc` wiring that exists only for the patches; the second profiling round for `bazel test` and for the lint build; the parity check; the finding updates.
- **Out:** feature work, Android, run-time memory, the dev session (parked by the PO); T-0081's fixed overhead (its own task).
- **Files / areas touched:** `MODULE.bazel`, `MODULE.bazel.lock`, `.bazelrc`, `third_party/rules_patches/`, `tool/rules_fork.sh` (remote name), `tool/perf/bounds/`, BUILD files of BDD suites (`test_data`), `documents/`.

## Part 1: the bump
1. Pins in `MODULE.bazel`: the new `rules_dart` and `rules_flutter` archives, with URLs under `github.com/SimpleSoftwareOrg/ai_rules_dart` (the repository moved on 2026-12-12; the old `Mivr/ai_rules_dart` URLs only redirect). The same for the `rules_fork` remote.
2. **Drop all five queue patches** if the release contains their upstream originals: `ai_rules_dart/0001` to `0004` (upstream #242, #291, #295) and `ai_rules_flutter/0001` (upstream #213). Check each against the release's changelog before deleting it.
3. `.bazelrc`: keep `--@rules_dart//dart:analyzer_split_summaries=true` only if the released flag still exists and is still opt-in; replace our `--@rules_flutter//flutter:test_assets=//:test_assets` wiring with upstream's own name for the shared test asset tree (compare their flag and target with ours; gate 15 follows).
4. Try, each on its own and each reverted if it fails: removing `--repo_env=RULES_DART_TOOLS=source` (the macOS exit-137 workaround, F-0093, U-0006, upstream #191, fixed there by #207) and removing the `dart_version = "3.13.5"` pin (gate 14).
5. `test_data = False` on the BDD suites that need no assets (OPT 4; upstream's #214, its answer to U-0010, our #196); consider `gen_l10n = False` where a package has no ARB files; check whether gate 12 (every Flutter library lists its `pubspec.yaml`) is still needed.
6. Read the release notes for breaking changes that reach us. Known from upstream `main` on 2026-12-13:
   - **#241 (`fix(analyze)!`)**: an `exclude:` that arrives through an `include:` now applies relative to the options file that includes it, as in `dart analyze`. This is our #238; it should make the generated-code seed of the parity check agree. Because it is a breaking change, compare the set of files the Bazel analysis excludes before and after.
   - **#336**: findings that need offsets across packages (base and final subtypes, unpromoted properties) are now reported. New diagnostics may appear in our code: fix them, do not ignore them.
   - **#334** (our #330): a split library reads its siblings from summaries. Expect 0 analyses in source mode.
   - **#337**: Gazelle `dart_split_limit` (opt-in). Not needed for the bump; note whether it could replace the hand-made split of `mc_test_steps` and `mc_test_utils` (T-0094 OPT 3).

## Part 2: the analyzer, measured again (what T-0097 left open)
Everything T-0097 could measure on the current pins is measured (F-0100). These wait for the release:
1. **Counts first:** `DartAnalyze` actions in source mode (13 of 721 today; expect 0); analyses re-run after E01, E02, E03, E04 (1, 25, 12, 469 today).
2. **Timed lint (B4, arm D), released rules against today's `main`:** clean, null, null after a server restart, E01 to E04. The numbers to beat are window 7's: clean 77.6 s; E01 0.9 s; E02 2.0 s; **E03 15.7 s and E04 36.2 s**, which #334 should bring down (a core body edit was 1.8 s before the test packages were split).
3. **The edits window 7 did not repeat:** E07, E13, E30 (a test file) and E31 (an edit that introduces a lint). They were last timed in window 2, before the backports.
4. **The developer's command, never timed with the summary fixes:** `tool/analyze.sh` end to end (it adds the affected-target query to the build) and arm A (`--config=analyze`, the checks without kernels): clean, E01 to E04, with **peak memory and what stays resident**. Window 7 ran arm D, whose peaks (6.6 to 8.2 GiB) include the kernel workers a developer's check does not start. Memory is the half of the PO's question that is still answered only for the full lint build: the stock analyzer peaks at 0.55 GiB after an edit and leaves nothing resident.
5. **Upstream's opt-in analyzer flags, each as an arm against the default** (F-0100, question 7): `--worker_extra_flag=DartAnalyze=--analysis-cache-dir=<abs dir>` (and the same for `DartAnalyzerSummary`): null after a restart and E01 to E04; `--worker_extra_flag=DartAnalyze=--analysis-fine-dependencies`: E04. Not the worker count (arm W was 2.3 times slower).
6. **Parity:** `tool/checks/T-0097-AC2_analyzer_parity.sh` (22 seeds) and `tool/checks/T-0097-S3_split_summaries_seeds.sh` on the bumped tree. A diagnostic the Bazel analyzer misses blocks the merge.
7. **Then update F-0100's recommendation.** If core edits come back under `dart analyze`'s 3.9 s, `tool/analyze.sh` is the faster check for every edit and the advice "keep `flutter analyze` for core edits" goes.
8. **Not planned** (say so if the PO wants it): the memory of the IDE's analysis server. Bazel cannot replace it, and T-0097 did not measure it.

## Part 3: tests, measured again
The PO's "next set of profiling". Same method as F-0097 (ABBA pairs, quiet machine, mains power), released rules against today's `main`: clean `test //...`, null, E01 to E04, E13, an image edit, a step edit, a golden-harness edit. Then, as counts first and timed only if the counts move: `test_data = False`, the `closed_outlines` A/B, `--local_test_jobs` and sharding (P-146 d to f). The K4 bounds in `tool/perf/bounds/*.json` learn the new mnemonics (P-146 c).

## Acceptance criteria
- **T-0098-AC1:** Given the release, when the tree is bumped, then no queue patch remains (or each one that remains is named in the hand-off with the reason), `tool/rules_fork.sh check` passes and the TL merge gates pass.
- **T-0098-AC2:** Given the bumped tree, when the parity check and the seeds control run, then every seed has the verdict it had before or a better one, and no diagnostic is Bazel-missed.
- **T-0098-AC3:** Given the bumped tree, when the counts run, then the number of `DartAnalyze` actions in source mode is reported (expected 0) with the analyses re-run after E01 to E04.
- **T-0098-AC4:** Given the timed windows (run by the TL), then F-0100 and F-0097 each gain a section with the new numbers beside the old ones, and F-0100's recommendation is updated.
- **T-0098-AC5:** Given the developer's command, then its time and its peak and resident memory after E01 to E04 are in F-0100 beside the stock analyzer's.

## Constraints
- Timed runs: the Mac on mains power, lid open, nothing else running; `tool/perf/run_matrix.py` from the dedicated worktree; a window stays under 2 hours.
- Own output bases; never a shared server; never a tracked file left dirty; the fork override never left in the tree.
- Commit after every green step; never push; edit only this task file's Log, new findings, new upstream drafts and code.

## Log
Append-only, newest last.
- 2026-12-13: Created by the TL when T-0097 closed, so that what waits for the release is written down in one place. Not dispatched: no release yet. Upstream `main` at `3371bd9e` has #241 and #334 merged (our #238 and #330), with #336 and #337.
- 2026-12-19 (TL): **Unblocked.** The PO: "Update bazel rules to latest stable version". Upstream released `rules_dart-v1.0.0` and `rules_flutter-v1.0.0` on 2026-12-17 and **`rules_dart-v1.1.0` and `rules_flutter-v1.1.0` on 2026-12-18** (neither a pre-release); between them and our pins lie `rules_dart` 0.45.0, 0.45.1 and `rules_flutter` 0.50.0, 0.51.0. Target: 1.1.0 for both. TL decisions for the dispatch:
  - This dispatch is Part 1 plus the counts and the parity check (AC1 to AC3). The timed windows (AC4, AC5) stay with the TL and need mains power; the Mac is on battery today.
  - The PO said "bazel rules", so the other rule modules in `MODULE.bazel` move too (`rules_apple`, `rules_swift`, `apple_support`, `rules_cc`, `platforms`, `bazel_skylib`): to the newest Bazel Central Registry version that the release's `docs/SUPPORT.md` does not rule out and that passes the gates, each as its own commit so one can be reverted alone. Bazel itself (9.3.0) is not a rule and stays unless the release requires a newer one.
  - Flutter stays 3.47.7 (`.fvmrc`, ADR-0008) if 1.1.0 still lists it. The release's default is 3.47.9 and its prebuilt tools exist only for 3.47.9, so the tools may have to stay built from source. If 3.47.7 is no longer listed, the engineer stops and reports: moving the Flutter SDK is a TL decision with an install on the PO's machine.
  - The 1.0.0 notes list about 60 breaking changes. Those that can reach us: `dart_analyze` stages only the `analysis_options.yaml` files above each target and a relative `include:` must point upward or use `package:`; the 0.45.0 `exclude:` changes (#241); project `flutter_test`s share one asset tree by default (our patch `ai_rules_flutter/0001` and `//:test_assets` should go); iOS apps build for iPhone and iPad by default; iOS apps take their version from the pubspec; the whole `Runner/Assets.xcassets` is compiled; `.bzl` files moved under `internal/`; `analyzer_split_summaries` is marked experimental; `flutter_test` fails when zero tests are discovered; `--bundle-min-kernels` is 2. The upgrade page is `docs/upgrading.md` upstream.
- 2026-12-19 (TL): **The PO, after the dispatch:** "Once updated, i want you to test the performance of cold launch, full cache hit and incremental builds". Read as build scenarios (it follows the bump and names cache hits and incremental builds beside it), not the app's launch time. This is the timed round of Parts 2 and 3, run by the TL once the bump is merged, as `tool/perf/run_matrix.py ab` with A = `main` before the bump and B = the bumped tree, for `bazel test //...` and for the lint build:
  - **cold:** a clean build on a fresh server with no disk cache;
  - **full cache hit:** the warm null build and the null build after a server restart; also a clean output tree against a full disk cache if the harness can run that cell (to check, a new cell otherwise);
  - **incremental:** E01 to E04 (leaf body, leaf API, core body, core API), then E13, an image edit and a step edit as the window allows.
  Timed runs need mains power and a quiet machine; the Mac was on battery at this entry.
- 2026-12-19 (Engineer, Part 1): branched from `origin/main` `ba2fb237` (the TL's `c072f5af` plus the timing note). Evidence in `documents/evidence/T-0098/`; one commit per step.
  - **Release facts checked.** Both archives downloaded; their SHA-256 equals the integrity of the release notes. `git ls-remote --tags`: `619d3d7e` and `ac438f9b` are the annotated tag objects; the commits are **`bdb14f9e`** (rules_dart-v1.1.0) and **`f7406d15`** (rules_flutter-v1.1.0), and the `# rules_fork:` comments name those. The archives hold no changelog and no `docs/`: the changelogs are the GitHub release bodies (read for rules_dart 0.45.0, 0.45.1, 1.0.0, 1.1.0 and rules_flutter 0.50.0, 0.51.0, 1.0.0, 1.1.0), `docs/upgrading.md`, `SUPPORT.md` and `API-STABILITY.md` were read at the tag commit.
  - **Step 1, pins** (`1a3b9408`): `archive_override` of the 1.1.0 archives from `SimpleSoftwareOrg/ai_rules_dart`; the lock shrinks (dev-only modules leave the graph). The queue patches can no longer apply (#334 reshaped the code they touch), so their `patches` lists went in this commit. `test //...`: 504 of 504, all executed; the test-target set equals `origin/main`'s (504 run, 506 in `tests(//...)`; STATUS's "500" is stale).
  - **Step 2, queue** (`0fe3b0ed`): all five patches deleted; each upstream original (#213, #242, #291, #295) is an ancestor of the release commits (`upstream-originals-in-release.tsv`). `rules_fork.sh` needed no change for the new remote or the empty queue; with private clones its `check` verifies commit, subdir and url tag of both modules (`step2/rules_fork_check_verified.txt`). No patch remains.
  - **Step 3, `.bazelrc`** (`454b642f`, `a29397ac`): `analyzer_split_summaries` **kept**: it exists, is opt-in (default `False`), is experimental since 1.0.0, and still pays: 274 of 719 `DartAnalyze` in source mode without it, 0 with it (`step3/split_summaries_on_off.md`). `--@rules_flutter//flutter:test_assets=//:test_assets` **is** upstream's mechanism (#213, same flag, same rule and attributes); 1.0.0's automatic per-package sharing applies only to tests that name their package's `pubspec.yaml`, which ours do not, so the line and `//:test_assets` stay. **Gate 15 changed:** 1.0.0 adds one rules-owned `FlutterAssets` (`@rules_flutter//flutter/private:tester_shaders`, the shaders compiled once) to every test's closure; the gate now sets that one aside, fails if it appears more than once, and keeps its assertion (exactly one tree, `//:test_assets`) and its negative control (347 per-test trees). The consumer preset is `dart/consumer.bazelrc` of 1.1.0 verbatim (new worker caps; `--reuse_sandbox_directories` and `--experimental_shrink_worker_pool` dropped upstream); budget16's comments follow the new worker model, values unchanged. Every config parses (`step3/configs_parse.md`).
  - **Step 4a, `RULES_DART_TOOLS=source` removed** (`87bad176`): on a fresh output base with the repository contents cache off, the prebuilt pub scanner (Mach-O since #207, Dart 3.14.4's runtime) runs and every fetch passes; test 504/504 and lint pass (`step4/4a_result.md`).
  - **Step 4b, `dart_version` pin: tried, reverted** (`e36daef8`): without it fetch, test (504/504) and lint pass and every build action still reads Flutter's Dart and the 3.13.5 module compiler, but **gate 14 fails** (rules_dart's SDK 3.14.4 vs Flutter's 3.13.5). The pin stays; `MODULE.bazel` says why (`step4/4b_result.md`).
  - **Step 5:** 1.1.0 lists Flutter 3.47.7 (Dart 3.13.5) as **tested** (`docs/SUPPORT.md`). Nothing to do; SDK and `.fvmrc` untouched.
  - **Step 6, other modules** (`128fddb4`, `ac82c085`, `6c08a5f5`, `fec870a1`), bottom-up because the newest versions require each other: `rules_cc` 0.2.26 → **0.2.31**, `apple_support` 2.9.1 → **2.14.0**, `rules_swift` 4.1.2 → **4.5.0**, `rules_apple` 5.2.0 → **5.5.0**, all the registry's newest; `platforms` 1.1.0 and `bazel_skylib` 1.9.2 already are. MVS had raised none of them after step 1. SUPPORT.md rules none out (upstream's own CI pins exactly our old four). Each: simulator app build and `test //...` 504/504 (`step6/`). Bazel stays 9.3.0 (1.1.0 needs >= 9.0.0).
  - **Step 7** (`c1811bf1`): `mc_bdd_tests` passes `test_data = False` (one line in `tool/bazel/defs.bzl`, no BUILD file or generator template changes): the 86 suites lose 181 `.feature` and golden files they never read, and all pass. `gen_l10n = False`: not applied, no gen-l10n target exists (no `l10n.yaml`, ADR-0019). Gate 12: kept; since 0.51.0 the `flutter_library` macro adds the package's `pubspec.yaml` itself, so the gate only still catches a library in a sub-package without one (`step7/test_data_gen_l10n_gate12.md`).
  - **Step 8:** no new diagnostic from #336 (lint `//...` green before any code change). #241 measured with a seeded error on both trees: 0.44 analysed all 969 committed generated files, 1.1.0 excludes all of them, as `dart analyze` does; the controls stay analysed (`step8/excluded-files-comparison.md`). Gate 13's kinds re-derived from 1.1.0: one new runner rule (`build_runner_unavailable_binary`) added; mnemonics unchanged (`f91686a8`).
  - **Step 9:** counts (counts-only, on battery): **0 of 721 `DartAnalyze` in source mode** (13 before); analyses re-run after E01/E02/E03/E04: **1 / 25 / 1 / 469** (1 / 25 / 12 / 469 before) (`step9/counts.md`). Seeds control: PASS; `session` itself is now analysed against summaries (`step9/seeds_control.md`). Parity: PASS; every seed keeps its verdict except S14, Bazel only → same (`step9/parity.md`). #337 (`dart_split_limit`) cannot replace OPT 3's split (F-0101 item 9).
  - **Breaking changes that reached us:** #241 (the excludes, above); 1.0.0 "project `flutter_test`s share one asset tree" (not our tests: no pubspec; the shared shader bundle made gate 15 change); "iOS apps build for iPhone and iPad by default" (the app's `UIDeviceFamily` is now `[1,2]`, as stock `flutter create`; kept); "iOS apps take their version from the pubspec" (0.1.0; kept); "`analyzer_split_summaries` experimental" (kept, above); 1.1.0's consumer preset worker caps (taken, above); "renamed `min_os_version`" (a deprecation notice on `flutter_application`: renamed to `minimum_os_version` in the three hand-written app BUILD files, `5152856a`; no template uses it). Checked and not reaching us: `dart_analyze` stages only the options files above a target and a relative `include:` must point up (ours is `package:`); `.bzl` files under `internal/` (we load only `defs.bzl`, `ios.bzl`, `extensions.bzl`, `analyze.bzl`); the whole `Assets.xcassets` (the app builds and boots); `flutter_test` fails on zero tests (504 pass); `--bundle-min-kernels` 2 (no change needed); the Android, macOS, Linux, Windows, xtool, SwiftPM and CocoaPods entries (iOS without plugins).
  - New finding **F-0101**. Gates and the rest: see the Outcome.

- 2026-12-19 (Engineer, review fix round; one commit per item, evidence in `documents/evidence/T-0098/review/`):
  1. **iPhone only** (`9c0892c5`): `MC_IOS_FAMILIES = ["iphone"]` in `tool/bazel/defs.bzl`, `families =` on the three
     `flutter_ios_app`s; each built app's `UIDeviceFamily` is `[1]` (`item1_device_family.md`). Plan 03 §5.
  2. **`analyzer_fix_outputs=false` under `common`** (`fbb7e163`), a stated deviation from the preset (U-0017):
     `build //...`, `test //...`, `build --config=lint //...` print no "discarding analysis cache"; `DartFix` in
     the lint graph 722 → 0 (`item2_fix_outputs_common.md`).
  3. **`tool/perf` knows 1.1.0** (`33073b01`, `36fe64b2`): mnemonics from aquery summaries of the bumped test, lint
     and app graphs (`item3_mnemonics_*.txt`). `edits.GROUPS` K / Az take the `*Big` pools; `DartOutlineStable`
     (old rules) is a hi-only member of K (`edits.HI_ONLY`, `resolve_terms(hi=True)`); `NOT_UNDER_ANALYZE`,
     `test_anatomy.KERNEL`, `buildstats.FAMILIES`, `analyzer_report` follow; new `tests/test_t0098_mnemonics.py`;
     the harness's 242 tests pass (`item3_perf_unittest.log`). New bounds for both A/B arms:
     `tool/perf/bounds/rules-0.44-ba2fb23.json` and `rules-1.1.0-33073b0.json` (`item3_bounds_summary.md`; the older
     0.38 / 0.42 files are left as they were). **Full-cache-hit cell:** `run_matrix.py ab` has none. Its clean cells
     pass `--disk_cache=` (empty), `N` is a warm null build, `NR` a null build after a restart in the same output
     base; `run`'s `o1` (two clones sharing a fresh disk cache) is the nearest, but it is not an A/B. Smallest
     addition: in `run_ab`'s clean loop, a cell label (say `--clean B3:D:dc`, recorded as `C-dc`) that first fills a
     run-owned disk cache per side with one unmeasured build (its own throwaway output base), then measures each
     repeat on a fresh server and an empty output base with `disk_cache=` that directory (`run_build` already takes
     `disk_cache`); about 30 lines in `run_ab` and the CLI parser, plus a unit test with the fake Bazel. With a disk
     cache, `test //...` also takes the test results from it, so that cell measures "nothing executes".
  4. **Worker caps** (`eb1f5072`): `DartKernelLink` and `DartFormat` are non-sandboxed multiplex workers, also under
     `--config=ci`; `--worker_max_instances=…=1` binds nothing (8 `DartFormat` and 4 `DartKernelLink` requests at
     once, one process per worker key); a control shows `--worker_max_multiplex_instances` governs them
     (`item4_workers_plain.md`, `item4_workers_ci.md`, `item4_workers_control.md`). `.bazelrc` comments corrected,
     values unchanged; new draft **U-0018**.
  5. **`tool/README.md`** (`8059b43e`): gate 15 and 14 rows, the remote name.
  6. **The seed script** (`75464f1d`): `exclude_seed.py` takes the seed kind; `error` (the recorded numbers) is the default.
  7. **`tool/checks/T-0098-AC1_empty_queue.sh`** (`97f565ad`): PASS, and FAIL on a stray patch
     (`item7_T-0098-AC1_empty_queue.md`). AC2 and AC3 checks named in the Outcome.

## Outcome
**Part 1 (the bump) and AC1 to AC3: done by the engineer, 2026-12-19.** AC4 and AC5 (the timed windows) are the TL's.

| Module | Before | After |
|---|---|---|
| `ai_rules_dart` | 0.44.0 (`Mivr/…`, 4 queue patches) | **1.1.0** (`SimpleSoftwareOrg/…`, `bdb14f9e`, no patch) |
| `ai_rules_flutter` | 0.49.0 (1 queue patch) | **1.1.0** (`f7406d15`, no patch) |
| `rules_apple` | 5.2.0 | **5.5.0** |
| `rules_swift` | 4.1.2 | **4.5.0** |
| `apple_support` | 2.9.1 | **2.14.0** |
| `rules_cc` | 0.2.26 | **0.2.31** |
| `platforms`, `bazel_skylib` | 1.1.0, 1.9.2 | unchanged (the registry's newest) |
| Bazel, Flutter, Dart pin | 9.3.0, 3.47.7, 3.13.5 | unchanged (3.47.7 is "tested" in 1.1.0; the pin stays for gate 14) |
| `.bazelrc` | `RULES_DART_TOOLS=source`, preset of 0.44 | no `RULES_DART_TOOLS`; preset of 1.1.0 |

| AC | Evidence (`documents/evidence/T-0098/`) |
|---|---|
| T-0098-AC1 | No queue patch remains (`third_party/rules_patches/` holds the two `BUILD.bazel` files only; `upstream-originals-in-release.tsv`). `rules_fork.sh check`: `step2/rules_fork_check_verified.txt` (verified against the new remote) and `ci-local/gate-1.log`. Gates: `ci-local/summary.md` (17 of 17), `flake/test-all-runs3-nocache.log` (504 × 3, 0 failures), `boot/boot.txt` + `boot/boot-dev.png`, `e2e/e2e-summary.md` |
| T-0098-AC2 | `step9/parity.md` (PASS: every seed as in `T-0097/parity-s3b.md`, S14 better; 0 Bazel-only, 0 unexplained stock-only) and `step9/seeds_control.md` (PASS) |
| T-0098-AC3 | `step9/counts.md`: 0 of 721 `DartAnalyze` in source mode; E01-E04 re-run 1 / 25 / 1 / 469 |

Per-AC summaries: `T-0098-AC1_queue_and_gates.md`, `T-0098-AC2_parity_and_seeds.md`, `T-0098-AC3_counts.md`.
Checks by AC: **AC1** `tool/checks/T-0098-AC1_empty_queue.sh` (new; not a CI gate); **AC2** the existing `tool/checks/T-0097-AC2_analyzer_parity.sh` and `tool/checks/T-0097-S3_split_summaries_seeds.sh`; **AC3** the existing `tool/perf/run_matrix.py run --cells series:B4 --counts-only --shared-machine --edits E01 E02 E03 E04` with `tool/perf/analyzer_report.py` (the command is in `T-0098-AC3_counts.md`).

- **Verification** (own output base `/tmp/mc-ob-T-0098-engineer`, never a shared server): `tool/ci/ci.sh` 17 of 17 (`ci-local/`, and on the handoff head `ci-local-final/`); `rules_fork.sh check`; the flake check `test //... --runs_per_test=3 --nocache_test_results`, 504 of 504, 0 failures; the `--config=sim` app (and the sandbox and spike apps) build, and the app boots on `mc-T-0098-engineer` (created and deleted); `tool/e2e_ios.sh` 24 of 24 on `mc-T-0098-engineer-85999` (created and deleted). Every config parses; one pre-existing `dart format` difference in `spike/` fails `T-0014-AC8`'s last row on `main` too.
- **Tests and gates changed:** gate 15 (`tool/checks/T-0095-AC1_one_test_asset_tree.sh`) sets aside the rules' one shared shader bundle and fails if there are more (rule behaviour, rules_flutter 1.0.0); its assertion and its negative control are unchanged. Gate 13's kind list gained a kind (stricter). No test deleted, skipped or weakened; no `// ignore:`; no golden changed.
- **Experiments:** 4a (`RULES_DART_TOOLS=source` removed): kept. 4b (`dart_version` pin removed): the build passes, gate 14 fails: reverted.
- **Decisions** (the engineer's, for review): kept `analyzer_split_summaries` (0 vs 274 source-mode analyses); kept `//:test_assets` (it is upstream's mechanism); took the 1.1.0 preset verbatim, worker caps included; kept the pubspec version (0.1.0); **iPhone only** (review fix: `families = MC_IOS_FAMILIES`, `["iphone"]`, on the three iOS apps, so `UIDeviceFamily` is `[1]` again as plan 03 §5 says; `review/item1_device_family.md`); `test_data = False` in `mc_bdd_tests`; `gen_l10n = False` not applied (no-op); gate 12 kept.
- **Proposed, not done:** (1) ADR-0020: the pins move to 1.1.0 / 1.1.0 (`bdb14f9e`, `f7406d15`) from `SimpleSoftwareOrg/ai_rules_dart`; the queue empty again; `RULES_DART_TOOLS=source` gone; `dart_version = "3.13.5"` kept only for gate 14; "no macOS prebuilt tools" no longer true (the scanner and `exe` tools are prebuilt; AOT snapshot tools still build from source for Dart 3.13.5). (2) Gate 14 checks the module compiler the Dart actions use (`dart_module_compiler_<v>` = Flutter's `dart-sdk/version`), then the pin goes. (3) done in the review round. (4) Gate 12 kept or dropped (now caught by the rules except for sub-packages).
- **Follow-ups:** the timed round should compare the new worker caps (an arm without them); buildgen's explicit `data = ["pubspec.yaml"]` is now redundant; `run_matrix.py ab` has no "fresh output base, full disk cache" cell (see the review-round log entry). (`tool/perf` and `tool/README.md`: done in the review round.)
- **Docs:** F-0101; upstream draft U-0017 (no rules bug blocks the bump; no queue patch added).
