# T-0094: `bazel test` as fast as it can be: kernel use and blast radius

| Field | Value |
|---|---|
| Status | In Progress: step 1 (analysis) and OPT 1 merged 2026-12-09 `fb9db69c`; OPT 2 and OPT 3 in progress; timed windows pending (AC) |
| Owner | crew: Engineer (Opus, the T-0089 engineer); the Tech Lead opens the timed windows |
| Verification | ADR-0015: `/code-review`, one fix round, TL merge gates. A change to rules, macros or the patch queue gets a narrow Verifier |
| Branch | `fleet/T-0094-test-speed` |
| Created | 2026-12-09 |
| Depends on | T-0089 (the harness, merged), T-0093 (the rules update; the measurements that count are taken on it) |
| Related | F-0082, F-0089, F-0090; plan 04 §4 (K3.3, K4), §5, §9.2 (X-15, X-16, X-17, X-18, X-19); plan 05 (test tiers); P-132, P-143, P-144 |

## PO request (2026-12-09)
"Focus entirely on bazel test profiling and make sure they are as fast as possible, in regards that dart kernel is being used in optimized way, and upon changing modules only a small group of tests is executed (based on blast radius)."

This replaces the rest of T-0089's plan: the app's run-time memory and the dev-session cells are parked.

## Two questions to answer with numbers, then act on
1. **Is the Dart kernel used in the best way for tests?** For `bazel test //...` (500 targets: 343 Flutter tests in one configuration, 157 pure-Dart tests under a transitioned one):
   - how each test gets its kernel: which libraries are compiled once as shared modules, which are compiled again per test target, per configuration or per variant (tracked and untracked widget creation, the app's debug variant against the tests'), and what each test links;
   - duplicated work: the same library compiled more than once in one build (count per label, with the reason: configuration split, variant, aspect); the Flutter framework and pub-package modules; tools built per configuration;
   - per-test fixed cost: entry-point compile, link, tester start-up, against the time the test itself runs;
   - where the wall time and the memory go in a clean test build and in a typical incremental one (critical path, worker pools, `--local_test_jobs`).
2. **When a module changes, does only a small group of tests run?**
   - **The blast radius of every package:** how many test targets are in its reverse dependency closure, and which edges put them there. A table for all 144 packages, with the worst offenders explained (test utilities that drag in everything, fixture packages every feature depends on, barrels, wiring, the app's tests depending on every feature, data dependencies such as `architecture_test`'s source lists and `pubspec.yaml`).
   - **Measured against expected:** for a matrix of edits (a leaf feature's body and API; a mid-level utility's body and API; `mc_prelude`'s body and API; a fixture data file; a test utility; a test step; an ARB string and a `.feature`, with regeneration; an asset; a wiring package; a BUILD file) record which test actions re-run, and compare with two baselines: the tests that depend on the changed file at all (Bazel's floor), and the tests that could observe the change (the ideal: a body-only edit can only matter to tests that link the library; an API-compatible edit should not recompile dependents).
   - **Kernel recompiles on an edit:** does a body-only edit stop at the library (the outline cut-off), and what breaks the cut-off (mixins, barrels, generated parts, missing outlines)?

## Then make it faster
Each change is measured before and after with the `ab` mode on a quiet machine, keeps every test passing with the same test-case set, and is a separate commit:
- **Repo-side, first:** dependency hygiene that shrinks blast radii (split or narrow test utilities and fixtures, drop unused deps, replace barrel dependencies with direct ones, move data dependencies out of hot paths); test target structure (sizes, shards, splitting the long BDD suites, per-file against per-package tests); configuration alignment so shared libraries compile once; worker and test-job settings.
- **A way to run only what an edit can affect:** `tool/ci/affected_tests.sh <base ref>` (or equivalent) that prints or runs the tests in the reverse closure of the changed files, checked against what `bazel test //...` re-runs with a warm cache. Say what it buys on CI over the disk cache alone.
- **Rules-side:** anything the rules do that wastes kernel work or widens invalidation goes into an upstream draft with a standalone repro; a patch to our queue only if the gain is large and the change small (the queue is empty today; a patch needs a Verifier).

## Order of work
1. **Now, on the current pins, untimed** (the Mac may be on battery; T-0093 is building too): the action-graph analysis of question 1 from `aquery` and the exec log; the blast-radius table from `bazel query`; the edit matrix as counts; the tooling these need (new files under `tool/perf/`, tests named `test_T_0094_AC1_*`).
2. **When T-0093 merges:** repeat the counts on the new pins and say what the update changed for tests.
3. **Timed windows (TL, AC, lid open, dedicated worktree):** the baseline for `test //...` clean, null, and the edit matrix; then each optimisation as an A/B. No invocation longer than about 100 minutes: a clean pair costs about 10 minutes of wall-clock time with the cool-down, not the build time alone (window 1 of T-0089 took 115 minutes for 20 clean builds).
4. **The report:** a finding with the kernel anatomy, the blast-radius table before and after, what was changed and what each change bought, and what is left for upstream.

## Acceptance criteria
- **T-0094-AC1:** the tooling: kernel-anatomy and blast-radius reports are reproducible commands with unit tests.
- **T-0094-AC2:** the kernel anatomy of `test //...`: shared against repeated compiles, per-test fixed cost, duplicates with reasons; on the pins of T-0093.
- **T-0094-AC3:** the blast-radius table for all packages, and the edit matrix measured against both baselines.
- **T-0094-AC4:** the timed baseline: clean, null, and per-edit time and re-run counts for `test //...`.
- **T-0094-AC5:** each optimisation with its A/B result, the unchanged test-case set, and all gates passing.
- **T-0094-AC6:** `affected_tests` with its check against Bazel's own re-run set.
- **T-0094-AC7:** the finding; upstream drafts for rules-side issues.

## Log
- 2026-12-09 (Engineer, step 1; untimed, counts only, with T-0093 building alongside): tools and analysis on the current pins (`8da1b00d`, code-identical to `f35ec4eb`). Summary, numbers and the ranked candidate list: [step1-summary.md](../evidence/T-0094/step1-summary.md).
  - **Tools (AC1)**, each with `test_T_0094_AC1_*` tests in `tool/perf/tests/test_t0094_ac1.py`:
    - `tool/perf/test_anatomy.py`: the kernel anatomy, from the exec log;
    - `tool/perf/blast_radius.py`: per-package and per-file radii, from `bazel query`;
    - `tool/perf/edit_baselines.py`: the edit matrix against the floor and the ideal;
    - `tool/ci/affected_tests.sh`, with its logic in `tool/perf/affected.py`.
  - **New edits** E20 to E26 join the B3 series: a mid-level utility's body and API, a fixture source, a test utility, a test step, a wiring package, a BUILD file.
  - **Headline:**
    - a clean `test //...` is 4,454 spawns: 27 % analysis aspect, 49 % per-test actions;
    - 683 of the 686 `FlutterAssets` and `FlutterExtractLibraryTags` actions are byte-identical repeats;
    - every link stages the whole Dart SDK (232 MiB);
    - 25 of 153 packages each re-run more than half of all tests;
    - the outline cut-off works (body edits recompile one library), but every test in the floor re-links;
    - re-runs match the import graph's ideal, except where data or the `test/` runfiles widen them;
    - no measured re-run falls outside the floor.
  - No BUILD, macro, `.bazelrc` or product code was changed.
- 2026-12-09 (Engineer): step 1 review fixes.
  - `affected.py` lists a moved file under both packages (`--no-renames`).
  - `test_anatomy.py` reads the variant from the output's base name only; only the per-row variant labels change (11 pure-Dart tests and a few external and tool spawns move from flutter to dart).
  - `tool/perf/junit_cases.py` collects and compares the test-case set from every testlogs directory.
- 2026-12-09 (Engineer): **OPT 1, analysis off the test path** (`28236c62`).
  - **Change:** `.bazelrc` drops `test --output_groups=+dart_analyze,+dart_format`. The lint gate (`--config=lint //...`, CI gate 3, the TL merge gate) keeps the aspect for every target, and `bazel test --config=lint` gives both in one invocation. The two `mcgen` probes (`T-0074-AC3`, `T-0079-AC2`), which relied on `test` to analyse generated tests, run lint themselves. `ci.sh`, `tl_merge_gates.sh`, `wave.sh`, `tool/e2e` and the READMEs needed no change: they either run lint already or don't describe the old default.
  - **Counts:** a clean `test //...` goes from 4,454 to 3,539 spawns (−20.5 %). E01, E03 and E20 are unchanged (body edits never re-ran analysis). The 285 analyzer summaries still run, read by nothing but each other: new rules-side candidate 11. [Counts](../evidence/T-0094/opt1-counts.md), [seeded errors still fail lint](../evidence/T-0094/opt1-lint-seeds.md). The merge gates are green.
  - **Proposed for the TL** (files I don't edit):
    - plan 03 §1.4 still shows `test --aspects=…` "Analysis + format under test"; it should read as in `.bazelrc` now;
    - `CLAUDE.md`, Verification, could add: "`bazel test` runs no analysis or format check; the lint step does (`build --config=lint //...`), so run both before a handoff."
- 2026-12-09 (Engineer): **OPT 1b** (`36ba910e`): the `dart_analyze` aspect is attached under `--config=lint` only.
  - **Why:** attached to every command, the aspect builds the closure's analyzer summaries through its `default` output group, so every test built 285 summaries that nothing reads. This explains and fixes candidate 11 on our side.
  - **Counts:** a clean `test //...` goes from 3,539 to 3,252 spawns (4,454 before OPT 1: −27 % in all). The lint seeds still fail the gate. [Evidence](../evidence/T-0094/opt1-counts.md).
- 2026-12-09 (Engineer): **OPT 2** (`cb6c1df8`): asset and font data only on the tests that load them.
  - **Evidence:** `tool/perf/data_probe.py` ran three `test --keep_going //...` runs: as is, without the image assets, without the fonts.
    - The image assets are needed by the 8 golden suites, `mc_ds_media:image_test` and the 6 fixture `provider_contract_test`s.
    - The fonts are needed by every test that starts a session through `mc_test_utils` (`mcLoadFonts()` throws without them) and by the goldens.
  - **Change:** `buildgen` and the two bricks follow that rule, and the hand-written BUILD files were edited target by target.
  - **Counts:**
    - tests listing `asset_files` 174 → 16, `fonts` 225 → 197;
    - an image edit (E11) re-runs 16 tests instead of 174;
    - runfiles entries 47,049 → 35,505;
    - the JUnit case set is identical (5,592 on 500 targets, all pass), and no golden changed;
    - the merge gates are green with the full `gen --check --all`.
  - [Evidence](../evidence/T-0094/opt2-counts.md).
- 2026-12-09 (TL decision, recorded by the Engineer): **the session helper keeps loading the fonts.** Tests that measured text in the fallback font would test something else, and font files almost never change, so the font radius of 197 tests is accepted. No further probe run.
- 2026-12-09 (Engineer): **OPT 3 design** (before the bulk change).
  - **Can several Bazel libraries share one Dart package name?** Yes, on both pin sets. A probe split `mc_test_steps` into `:steps_interaction` (the 11 interaction steps) and the rest, both with `package_name = "mc_test_steps"`, and built and ran a BDD suite and `overlay_steps_test` with an exec log, on `406fc99a` (`rules_dart-v0.38.0`) and on T-0093's `49533ac1` (`rules_dart-v0.44.0` / `rules_flutter-v0.49.0`).
    - Both pass.
    - The kernel compiles **one module per Bazel target**: `steps_interaction.flutter.kmod` holds the 11 interaction libraries, and `mc_test_steps.flutter.kmod` the other 44, compiled against the first one's outline.
    - No library is compiled twice. Neither module reads the other's sources, and the dependents' entry compiles read none.
    - The new pins add `DartOutlineStable` per module (T-0093's T1), nothing else.
  - **Imports: migrated, not a thin barrel.** A test cannot import a barrel without depending on everything it exports, and `mc_arch_check` forbids `package:x/src/` imports from other packages. So each split library becomes a public file:
    - `mc_test_utils/lib/<seam>.dart`;
    - `mc_test_steps/lib/<group>/<step>.dart`, plus `lib/data_table.dart`.
    - The two internal step helpers stay in `lib/src/`.
    - Every importer is rewritten to the libraries whose names it uses: the generated BDD tests by `tool/gen.sh`, the hand-written tests by a one-off script.
    - The barrels stay, as targets nothing depends on.
  - **The split:**
    - **`mc_test_utils`:** one target per file, each named after its file, with `fonts` carved out of `golden.dart` so the session stops pulling the golden harness. The targets are `fonts`, `fixture_assets`, `golden` (needs `fonts` and `fixture_assets`), `mocks`, `test_flags`, `backend_harness`, `session` (needs `backend_harness`, `mocks`, `test_flags` and `fonts`), `test_container` (needs `session` and the 13 utility packages) and `init_flow` (needs `session` and `test_container`).
    - **`mc_test_steps`:** one target per step file (51), plus `data_table`, `storage_io` and `backend_failure_names`. Each step depends on exactly what it imports. A suite depends on the steps its generated tests import.
    - **Why per step and not per group:** each of the 5 groups is used by 80 to 85 of the 92 packages, so group libraries would barely narrow anything. Per step, the median step reaches 6 tests.
  - **Generators:**
    - `tool/gen`'s BDD generator indexes `lib/<group>/*.dart` and imports each step by its own URI, `mc_test_utils/session.dart` for `mcTestWidgets` and `mc_test_steps/data_table.dart` for tables.
    - `mcgen buildgen` maps a `package:` URI of a split package to the target of that file (`//utility/mc_test_steps:i_tap`), so the suite's and the tests' deps list exactly what they import.
    - `mc_bdd_tests` adds only `flutter` and `flutter_test` itself.
    - The bricks follow.
  - **Predicted radius** (`bazel query` graph of `406fc99a`, rewired by what each target's files use; scratch script, evidence to follow):

    | edit / file | tests now | predicted |
    |---|---|---|
    | E24 `i_cancel_the_dialog` | 109 | 2 |
    | E29 `the_backend_serves` (the most used step) | 109 | 81 |
    | all 51 steps, median / max | 109 / 109 | 6 / 81 |
    | E23 `test_flags` (part of the session) | 227 | 192 |
    | E27 `test_container` | 227 | 179 |
    | E28 `golden` | 227 | 22 |
    | `session`, `mocks`, `backend_harness` | 227 | 192, 192, 193 |
    | `fonts`, `fixture_assets`, `init_flow` | 227 | 215, 176, 166 |
    | packages above half the tests | 25 | 19 |

    - **Below half after the split:** `mc_analytics` 258 → 234, `mc_appearance` 252 → 226, `mc_feature_flags` 251 → 226, `mc_formatters` 248 → 222, `mc_fixtures_identity` 259 → 216 and `mc_ds_overlays` 157 → 57.
    - **Still above half:** the other nine whose tests come through `mc_test_utils` (`mc_mocked_backend`, `mc_di`, `mc_storage`, `mc_config`, `mc_api_client`, `mc_session` and others) each lose about 24 tests.
    - **Unchanged:** the DS chain (`mc_ds_tokens` 308 and the packages above it) is reached through the feature libraries themselves.
  - **Limits:**
    - The session is the hub: `mcTestWidgets` needs the backend harness, the mocks, the flags and the fonts. So an edit to any of them still reaches every session user (192).
    - Feature tests mostly use `initFlow`, so `test_container`'s 13 utility deps stay on 166 to 179 tests.
    - **Cost:** the step library goes from 1 module to 54, plus 8 more in `mc_test_utils`. That is about 61 more library compiles and import checks in a clean build, each over one or a few files. The clean counts will show it.
- 2026-12-09 (Engineer): **OPT 3 done** (`2a994edb`, `4aec2c0f`, `b16aa349`; merged with `origin/main` `7b8921fb` in `dd479fb0`; `tool/perf` updated for v0.44.0 in `b2c9ac3f`).
  - **Change:**
    - each step and each test utility is its own Bazel target, under `lib/` and outside `src/`;
    - `tool/gen` imports each step by its own URI;
    - new `mcgen split-imports`, applied to every file mcgen renders and used to migrate 536 hand-written files;
    - `buildgen` maps imports to the per-library targets;
    - `mc_bdd_tests` no longer adds the barrels;
    - hand-written BUILD files list per-test libraries;
    - the regenerated files are committed.
    - F-0094.
  - **Counts, new pins:**
    - test runs: E24 108 → 2, E28 216 → 21, E29 108 → 81, E27 216 → 179, E23 216 → 192 (the old pins give the same);
    - links equal the static floor;
    - packages above half of the tests: 25 → 18;
    - a clean `test //...` costs 183 more spawns (61 modules, each with an import check and an outline copy);
    - JUnit cases identical (5,592), no golden changed;
    - all 21 gates green.
  - [Evidence](../evidence/T-0094/opt3-counts.md).
  - **`tool/perf` on v0.44.0:**
    - `DartOutlineStable`, `DartKernelBig` and `DartLinkCheck` are in `test_anatomy.KERNEL`;
    - exec-config entry modules and `.linked.dill` links count as tools;
    - `.koutline.raw` counts as a module input;
    - `edit_baselines.KERNEL` gains the two new kernel mnemonics.
    - The K4 `bounds/*.json` groups are not updated (pending).
  - **Not done:**
    - the bricks (`feature_search_build`, `feature_section_detail_package`) still name the barrels. They are buildable, and `buildgen` narrows them;
    - the `closed_outlines` A/B (next).
    - OPT 4: per T-0095, the `test/` data fan-out has only the package-boundary workaround. E13 was not in this round's counts.
- 2026-12-10 (Engineer): **OPT 3 review fix round** (`7bfbf96c` … `1c63b7d0`, then the merge of `origin/main` `1fa40102` in `4edfd523`).
  - **The five findings:**
    - the barrel no longer exports the internal failure names, and the table test covers each barrel's whole export closure;
    - the T-0029 scaffold and stock-fallback checks run on the split layout, and both PASS;
    - `tool/gen.sh` runs buildgen for the BUILD files it owns and names a hand-written suite's missing step deps (`MISSING_DEP`), with a scenario check;
    - the one-pass comment and string scanner, under which re-splitting the 540 migrated files changes none;
    - `edit_baselines --tree-root/--side` and tree-aware edit terms, proved by a counts-only A/B across the layout change (E24 109 → 2, E28 227 → 21, nothing outside the floor on either side).
  - **Nits 6 to 8:** done, except the plan 05 lines, which go to the TL.
  - **The two bricks:** they no longer name the barrels.
  - **On the merged tree:**
    - all 22 gates pass;
    - JUnit cases identical (5,592);
    - a clean `test //...` goes 3,249 → 3,432 (+183);
    - the 20-run flake check passes for 12 of 12.
  - **Pending:** `discovery_search_typing` T-0046-AC6 "Clearing the recent searches while a search is being saved…" failed once under heavy load. It waits on real I/O with `mcFinishStorageIo`'s 50 ms quiet window. It is pre-existing; OPT 3 changed only its imports.
  - [Evidence](../evidence/T-0094/opt3-fix/README.md).
- 2026-12-09: Created and dispatched (TL). The one timed window of T-0089 that completed (old rules against `rules_dart-v0.38.0`: the app build and lint about half the time, F-0089) did not reach the test build; this task takes it up.

## Merge of step 1 and OPT 1 (TL)
- 2026-12-09: step 1 (`56fefcba`) answered the two questions with counts on `rules_dart-v0.38.0`:
  - **Kernel:** modules are compiled once per configuration and shared; each test has its own entry compile and link; the outline cut-off works on every body edit; 55 of 791 compiles are duplicates across the two test configurations.
  - **Waste around it:** the analysis aspect on every test (27 % of 4,454 spawns); 343 `FlutterAssets` and 343 `FlutterExtractLibraryTags` actions with two and one distinct outputs; every link staging 232 MiB of SDK files; nothing shared between the app and the tests.
  - **Blast radius:** 25 of 153 library packages reach more than half of the 500 tests; the fan-in points are `mc_test_utils`, the step library, and asset and font data.
  - Evidence: `documents/evidence/T-0094/step1-*.md`.
- `/code-review` (low) on step 1: `affected.py` missed the package a file moved out of; `test_anatomy.py` matched `flutter_` in package names. Both fixed (`395c6532`, `71657301`).
- **OPT 1** (`28236c62`): `.bazelrc` no longer requests the analyze and format output groups under `test`. A clean `test //...` goes from 4,454 to 3,539 spawns (−20.5 %: 500 `DartAnalyze` and 414 `DartFormat` gone; 285 analyzer summaries remain, see candidate 11). `tool/checks/T-0094-OPT1_lint_catches_seeds.sh` shows the lint gate still fails on an analyzer seed and a format seed, in a library and in a test file. Two `mcgen` probes gained a lint step.
- The TL merged `--no-ff` (`fb9db69c`). `tool/checks/tl_merge_gates.sh` on the merge result: every gate passes, 500/500; the lint build still runs the aspect; the tree is clean and HEAD did not move.
- TL edits: `CLAUDE.md` (run both `test` and the lint step before a handoff) and plan 03 §1.4 (marked superseded).
- Nit for the engineer: the new `.bazelrc` comment says "1,199 of 4,454 spawns"; the measured saving is 915.
- Rules-side candidates (per-test asset bundles and library tags, SDK staging at link, duplicate compiles across configurations, the unread summaries, `test/` files as data of every test) go to **T-0095** for patches and upstream reports.
