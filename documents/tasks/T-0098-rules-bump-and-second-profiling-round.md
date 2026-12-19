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

## Outcome
