# T-0089: Profiling campaign 2: build time and memory without Bazel codegen, app memory at run time, and a dev session

| Field | Value |
|---|---|
| Status | Closed 2026-12-09: the harness (phase 1, step 0) is merged and one timed window ran (F-0089); the PO redirected the remaining work to test speed only (T-0094). Run-time memory and the dev session are parked |
| Owner | crew: Engineer (Opus, worktree) for the harness and the runtime measurements; the Tech Lead opens the timed windows |
| Verification | ADR-0015: `/code-review`, TL merge gates (harness unit tests). The numbers are evidence |
| Branch | `fleet/T-0089-profiling-campaign-2` (not created yet) |
| Created | 2026-12-03 |
| Depends on | T-0086 (merged); T-0082, T-0083 (the harness and its `ab` mode) |
| Related | P-133, P-135, P-132; F-0082, F-0089; plan 04 §3 (B5), §4, §5, §7; plan 06 (M0, M4) |

## PO request (2026-12-03)
"Proceed with bazel profiling, especially around build time and RAM usage during the build and while the app is running."

## Done so far (TL, 2026-12-03, run `20261203T1200-S0-N-6de62ee`)
Clean builds ×3 for B1 (arms D and T), B2, B3 (arms D and T) and B4, plus the bare and instrumented null builds on B1. Results and the comparison with campaign 1 are in [F-0089](../findings/F-0089-clean-builds-after-committed-codegen.md).

## Scope of the rest
- **In:**
  1. **Harness, first** (no timed window needed):
     - fix the `ab` mode issues in P-135 before any A/B is trusted;
     - teach the edit corpus the regeneration step: an edit to a generator input (E07 freezed field, E09 ARB string, E13 `.feature`) applies the source edit **and** runs `tool/gen.sh` for the package; the regeneration is timed separately from the build;
     - rewrite the expected rebuilt sets for the tree without codegen, with P-132 (b)'s corrections;
     - give B2 a body edit that survives AOT (P-132 c).
  2. **Build cells** (TL-run, AC power, exclusive window): N and NR for B1 to B4; the edit series for B1, B3 and B4, and B2 with the AOT-surviving edit; B4 on arm T; the noise cell again.
  3. **`DartKernel` worker memory (X-08):** a cap sweep (`--worker_max_multiplex_instances=DartKernel` at 2, 4 and 8, the total worker memory limit, shrink and quit-after-build), measured with the `ab` mode; propose which part of `budget16` becomes the default. This takes over what was left of T-0085.
  4. **App memory at run time** (new): on a task-owned simulator `mc-T-0089-perf`, created and deleted by the task:
     - the app process's `phys_footprint` at launch, after a scripted journey (home → characters → a detail page → search → settings → back) and after 60 s idle;
     - debug (JIT) and profile builds, three launches each;
     - the Dart heap alongside, from the VM service where the build mode allows it;
     - the Simulator's own processes reported separately.
  5. **A dev session** (plan 04 B5 and §7's resident load): with the Simulator and the app running, measure build peak memory and edit times for E01 and E03 on B1, against the same cells with nothing running. Report the total: Bazel tree plus Simulator plus app.
  6. **Growth:** repeat the clean cells and the null build after each T-0087 wave, with the package count and LOC by class, and fit the exponents (K10) once there are at least three sizes.
  7. **Report:** a run summary per window, and a finding that updates F-0089 with the edits, the runtime numbers and the worker sweep.
- **Out:** L2 and L3 (a VM or a real 16 GB Mac), physical devices (Q-014), S4 synthetic workspaces.
- **If the rules migration goes first** (plan 06): items 2, 3 and 6 run on the new rules; F-0089 is the "before".

## Acceptance criteria
- **T-0089-AC1:** the `ab` fixes and the regeneration step have unit tests named `test_T_0089_AC1_*`; the rebuilt-set bounds for the new tree are committed before the edit cells run.
- **T-0089-AC2:** the build matrix is complete with no contaminated cell aggregated.
- **T-0089-AC3:** the worker sweep table and the proposed `.bazelrc` change, with byte identity and all tests passing under it.
- **T-0089-AC4** (changed by the TL, 2026-12-04): app memory at launch, after the journey and at idle, **debug build on the simulator; profile and release need a device (Q-014, asked of the PO)**, with the simulator created and deleted by the task (`simctl list` before and after in the evidence). Every table of it says that debug-mode memory (JIT, the VM service on, asserts on) overstates what a release app uses.
- **T-0089-AC5:** the dev-session cells against their quiet twins.
- **T-0089-AC6:** the finding and the run summaries; the gates pass.

## Log
- 2026-12-03: Created (TL). The clean cells were measured in a TL window right after T-0086 merged (F-0089).
- 2026-12-03 (TL): growth point 1 measured after T-0087 wave 1 (80 packages): F-0089 §Growth point 1. Memory is flat; app builds +3 to +6 %; lint +16 %.
- 2026-12-03 (TL): growth point 2 after T-0087 wave 2 (100 packages): F-0089 §Growth point 2, with the first exponents over three sizes. App builds 0.36 to 0.44, tests 0.66 (arm D) and 1.02 (arm T), lint 1.11; memory flat.
- 2026-12-03 (TL): growth point 3 after T-0087 wave 3 (114 packages): F-0089 §Growth point 3. Four sizes: app builds 0.39 to 0.48, tests 0.55 (arm D) and 0.95 (arm T), lint 1.01; memory flat.
- 2026-12-03 (TL): growth point 4 after wave 4 (124 packages) is partial: B1 clean 58.4 s and 4.1 GiB, null build 0.30 s. The Mac was unplugged at 23:16 and restarted; B2, B3 and B4 were not measured at this size.
- 2026-12-04 (TL): **a perf window was lost to a TL mistake.** The "before" point on the 144-package tree was started at 09:26 in the TL worktree; at 09:26:48 a `/code-review` of T-0091 checked that branch out in the same worktree, so the run measured the migration branch (124 packages, new rules) from then on. The run is renamed `INVALID-20261204T0930-mixed-tree` and is not used.
  - **Rules for the rest of the campaign:**
    - perf windows run from a dedicated worktree that nothing else uses;
    - no review or gate run is started in the measured worktree;
    - "before" (the last commit on the old pins) and "after" (the migration merge) are measured back to back in one window, interleaved, since both trees stay in git.
  - **Unplanned preview, not a result:** the repeats that ran entirely on the migration branch `cb55832a` (124 packages, `rules_dart-v0.38.0` / `rules_flutter-v0.42.0`, quiet machine, AC) were B1 clean 34.8 and 34.7 s with a 3.0 GiB peak (the old rules at the same package count: 58.4 s, 4.1 GiB); B2 clean 22.0 s ×3 with 1.7 GiB; B4 clean 59.6 s with 7.2 GiB, n = 1 (the old rules at 114 packages: 98.6 s, 10.7 GiB). The trees differ in more than the rules, so the controlled comparison is still to do.

- 2026-12-04 (Engineer, phase 1): the harness for items 1 to 8 is on `fleet/T-0089-profiling-campaign-2`. All of its runs were untimed (`--counts-only --shared-machine`, or tooling proofs) while T-0091 was building. None of the numbers is a result.
  - **Item 1:** the `ab` fixes (P-135 a to e). In addition, the `ab` mode now takes null, restart and per-arm clean pairs.
  - **Item 2:** `--tree REF`. Timed runs require it. Every record carries the commit read from the clone, and a build whose tree moves fails its cell.
  - **Item 3:** edits regenerate. `regen-check` passed on `origin/main`, see [log](../evidence/T-0089/AC1-regen-check-origin-main-f9c92c3.log).
  - **Item 4:** bounds for the old pins, committed in `c233d959` before any edit cell ran: `tool/perf/bounds/old-pins-f9c92c3.json`.
  - **Item 5:** E01A and E03A. E03A first sat in `Result.fromAsync`, which the app never calls, so its dill did not change. It moved to `Success.fold`.
  - **Item 6:** `classes_check.py`.
  - **Item 7:** `appmem.py`, with a proof of 3 launches on `f9c92c37` ([evidence](../evidence/T-0089/appmem-proof-1/)). Profile mode is impossible on a simulator ([evidence](../evidence/T-0089/profile-on-simulator-refused.txt), F-0090).
  - **Item 8:** `devsession:B1`.
  - Finding: [F-0090](../findings/F-0090-runtime-memory-harness-gotchas.md).
  - **Proof runs** (counts only; evidence in `documents/evidence/T-0089/`):
    - Counts smoke of B1, B2 and B3: precision 1.0 and recall 1.0 against the demanded bounds in every cell but the first E03A ([AC1-counts-smoke-1-minimality.txt](../evidence/T-0089/AC1-counts-smoke-1-minimality.txt)).
    - Dev-session smoke ([devsession-smoke-1.txt](../evidence/T-0089/devsession-smoke-1.txt)).
    - An `ab` counts run of `origin/main` against the T-0091 head; the classes check covers both rule generations ([AC1-classes-check.txt](../evidence/T-0089/AC1-classes-check.txt)).
  - **TL request:** `test_T_0016_AC4_peak_rss_bounded_on_synthetic_large_log` now measures the reader's growth over a baseline taken in the same subprocess. A new negative control, `test_T_0089_AC1_whole_file_reader_fails_the_streaming_bound`, checks that a reader which loads the whole file fails.
  - **Changed behaviour:**
    - `ab --base` is required; it used to default to `origin/main`.
    - The `codegen` sampler class is gone.

- 2026-12-04 (Engineer, review fix round; TL `/code-review` of `origin/main...7dc43703`). The tests are in `tool/perf/tests/test_t0089_ac1_review.py`.
  1. `revert-all` skips plain files, reverts the top-level state, and reports a broken state without stopping.
  2. `rm_tree` accepts appmem's prefix. A re-run replaces a leftover clone, and a failed clone or build is reported as an error.
  3. On a re-run with the same id, the old clone's edit state is discarded; a state that names no tree is refused.
  4. A SIGTERM handler is installed first thing in both tools. Two tests send a real SIGTERM to a child process: the simulator is deleted, Bazel is shut down and the edits are reverted.
  5. `appmem` (shared for a proof, exclusive for a result), `regen-check` and `resolve` take the perf lock.
  6. `regen-check` fails when `pub get` fails or the clone is dirty at teardown.
  7. A failing `git status` is never a clean tree.
  - E03A re-checked in a counts run: `FlutterAotMacho` runs, precision and recall 1.0 ([evidence](../evidence/T-0089/AC1-e03a-recheck.txt)).
  - AC4 is changed per the TL's decision, and the debug caveat is added to every table.
  - Correction: the Simulator's own footprint in the proof was 5.65 GiB (5,770 to 5,790 MiB), not 5.8 GiB. I had read MiB as GiB.

- 2026-12-04 (Engineer, step 0; untimed, on battery). `OLD` = `f676eb0b` (old pins, rules_dart 0.28.3 / rules_flutter 0.30.2), `NEW` = `f35ec4eb` (the T-0091 merge, 0.38.0 / 0.42.0). The bounds were resolved on private clones of exactly those commits.
  - **Bounds.** There are two committed versions of `tool/perf/bounds/new-pins-f35ec4e.json`. Only the second is ever used: no timed cell has run yet.
    - `63b87f96` holds **v3**, resolved before any edit cell ran on `NEW`. Its only group change was `AB` gaining `FlutterAssets`.
    - `f1524e1d` holds **v4** (`BOUNDS_VERSION` 4), resolved after the first untimed counts smoke on `NEW` showed four gaps. These are post-hoc corrections, stated as such, each from a mechanism the migration introduced:
      1. E02: a dependent that doesn't use the new parameter keeps its kernel (unused inputs), so `K` of D1 moves to hi, as E04's already was.
      2. E11: under the new rules assets reach a test through its pubspec and `data`, so lo is the tests listing `//utility/mc_fixtures_media:asset_files` and t(X) is hi.
      3. E13: the new rules give every test its package's `test/` files as runfiles, so TR of t(`.feature`) is hi. On `OLD` the `.feature` is no target, and `resolve` now records such a term as `absent_targets` instead of crashing.
      4. `DEVPKG` gains `FlutterAssets`, which runs `const_finder` on the AOT dill as `FlutterConstFinder` did on the old pins, so it is hi.
    - The same v4 terms are resolved for `OLD` as `old-pins-f676eb0.json` (`f1524e1d`). The v3 `old-pins-f9c92c3.json` is superseded; `run --bounds` refuses it.
    - Against v4, the recorded smokes score precision and recall 1.0 in 43 of 44 cells; the 44th is the first E03A, which was superseded and re-checked ([evidence](../evidence/T-0089/step0-minimality-v4.txt)). Every null build after a revert executed 0 spawns.
    - E01A and E03A reach `FlutterAotMacho` on B2 under both pins.
    - On `NEW`, `DartModuleCompilerKernel/Snapshot` and `FlutterAssetsToolKernel/Snapshot` are one-shot tool builds on external labels, so they are never in a first-party rebuilt set.
  - **Dry run of rows 1 to 4** (counts only, one pair each; [evidence](../evidence/T-0089/step0-dry-run-phase2.txt)):
    - Both clones built every cell. Each record carries its built commit.
    - No cell failed and no repeat was discarded.
    - Null builds executed 0 spawns on both trees.
    - Spawn counts, OLD against NEW: B1 clean 672 / 516; B2 154 on NEW; B3 4,594 / 4,454; B4 4,476 / 4,299; B1 E04 102 / 91; B3 E04 1,320 / 1,263.
  - **Classes.** `module_compiler` (the ~1 GiB singleplex kernel worker), `format_worker`, `kernel_link`, `tool_build` and `assets_tool`; `jspawnhelper` belongs to the Bazel server. All are placed before `dart_other`, so the old pins classify as before. On `NEW`, `other` is under 0.7 % of peak bytes in every cell and `dart_other` at most 5 MB.
  - **`regen-check --tree f35ec4eb`** passed: regeneration took 21 s per variant (51 s the first time). [Log](../evidence/T-0089/step0-regen-check-new-f35ec4e.log).
  - **`appmem` proof on `NEW`** ([evidence](../evidence/T-0089/appmem-proof-new/README.txt)): the new rules' app launches and walks all 8 steps, and the assets and fonts render. The simulator was deleted.
  - **`budget16` on `NEW`** ([evidence](../evidence/T-0089/step0-budget16-on-new-pins.txt)):
    - `DartKernel` workers are singleplex now, so `--worker_max_multiplex_instances=DartKernel` has no effect, and neither does `--worker_max_instances=FlutterKernelCompile` (not a worker).
    - `--worker_max_instances=DartKernel=2`, the analyzer and link caps, the worker memory limit and the resource limits still bite.
    - The new `DartFormat` pool (4 workers, about 0.6 GiB together) is uncapped.
    - On `OLD` the multiplex flag is the live one, so arm T means different caps on the two trees.

- 2026-12-04 (Engineer, step 0 review round; TL `/code-review` low of `origin/main...6091787f`). The tests are in `tool/perf/tests/test_t0089_ac1_classes.py`.
  1. **`resolve` fails on a missing label** unless the bounds file declares it absent.
     - `--expect-absent LABEL` writes the label into `expected_absent`; any other missing label fails, naming the term and the label (`test_T_0089_AC1_only_a_declared_absent_label_resolves_to_empty`).
     - Both files were re-resolved, with rebuilt sets byte-identical to v4. Only `old-pins-f676eb0.json` declares a label: the E13 `.feature`.
  2. **`classes_check --reclassify-all` only refines:** it never moves a classified process into `other` or `dart_other` (`test_T_0089_AC1_reclassify_all_never_moves_a_classified_process_into_dart_other`).
  3. **Argv is matched per incarnation:** the sampler records each incarnation's start time and sample window, and `classes_check` matches a peak row to the incarnation alive then. On older runs, a pid listed twice is not re-classified (`test_T_0089_AC1_a_reused_pid_never_takes_another_incarnations_argv`).
  - Nit, done: `other_processes` caps `other` and `dart_other` separately, `other` first (`test_T_0089_AC1_sampler_reports_incarnations_and_caps_other_apart`).
  - **Re-check:** the `other` shares are unchanged (`NEW` smoke 0.00/0.00 % and 0.25/0.64 %, clean 0.14/0.36 %, `OLD` 0.17/0.25 %; overall/worst).
  - **New:** the dry run's side A names `OLD`'s former ~1.4 GiB of `dart_other`. It is the `DartFormat` workers (about 1.35 GiB at the B3/B4 peak, arm T included, since `budget16` caps them on neither tree) and `kernel_link`.
  - **The stray Bazel server was not from `tool/perf`.** I ran each Bazel-using test module alone (`test_ac1_flags`, `test_ac3_env`, `test_ac4_execlog`, `test_ac5_profile`) and none left a server. All of them run in a copy of `testdata/genrule_ws`, with output bases under `/tmp` (`/tmp/mc-perf-flags-<pid>`, `/tmp/mc-t0016-ws-*/obase`), and shut them down. The stray server's workspace was the TL worktree root on its default output base, which no `tool/perf` test uses. The merge gates' Bazel calls all pass `--output_base=$OB`; the source is still open.
  - **These tests still use the bare Homebrew `bazel` 9.2.0, on purpose.** Under `tool/bazelw`, bazelisk would pick a Bazel version for the genrule workspace (which has no `.bazelversion`) from the network, and the AC1 and AC5 tests check that version's flag and command set. Left as is.
  - **Dedicated checkout: nothing assumes the usual one.**
    - `REPO` and `perf-out` come from the script's own location, and edit states record their tree.
    - Machine-wide, by design: the lock `/tmp/mc-perf.lock`, the scratch prefixes `/tmp/mc-perf-T-0082-<run id>` and `/tmp/mc-ob-T-0089-appmem-<run id>` (so run ids must be unique across checkouts), and the simulator name `mc-T-0089-perf` (one at a time).
    - `--tree` and `--base`/`--head` refs resolve in the checkout that runs the tool, so use the fixed commits.
    - `appmem.py`'s app build uses the shared disk cache: it measures the app, not the build.

### Phase 2 commands (final; for the TL: AC power, lid open, nothing else running, from a worktree nothing else uses)
`OLD` = `f676eb0b`, `NEW` = `f35ec4eb`, both fixed commits. Estimates are for a quiet machine, scaled from F-0089, the 2026-12-04 previews and the untimed regeneration (about 21 s per E07/E09 variant), and include the 60 s cool-downs. No invocation should run past about 100 min. Use a fresh `--run-id` for each.

| # | What (item) | Command (`python3 -I tool/perf/…`) | Estimate |
|---|---|---|---|
| 1 | Old against new, clean, part 1 (9) | `run_matrix.py ab --run-id <id>-ab-clean1 --base f676eb0b --head f35ec4eb --no-control --builds --clean B1:D B1:T B2:D B4:D B4:T --clean-pairs 2` | ~50 min |
| 2 | Old against new, clean, part 2 (9) | `run_matrix.py ab --run-id <id>-ab-clean2 --base f676eb0b --head f35ec4eb --no-control --builds --clean B3:D B3:T --clean-pairs 2` | ~35 min |
| 3 | Old against new, warm B1 (9) | `run_matrix.py ab --run-id <id>-ab-warm-b1 --base f676eb0b --head f35ec4eb --no-control --builds B1 --edits E01 E03 E04 E07 E09 --pairs 4 --null-pairs 4 --nr-pairs 3 --clean` | ~25 min |
| 4 | Old against new, warm B3 (9) | `run_matrix.py ab --run-id <id>-ab-warm-b3 --base f676eb0b --head f35ec4eb --no-control --builds B3 --edits E01 E03 E04 E07 E09 --pairs 4 --null-pairs 4 --nr-pairs 3 --clean` | ~60 to 75 min |
| 5 | App memory, debug (10, AC4) | `appmem.py run --run-id <id>-appmem --tree f35ec4eb --launches 3 --idle-s 60 --screenshots` | ~10 min |
| 6 | Dev session (10, AC5) | `run_matrix.py run --run-id <id>-dev --tree f35ec4eb --bounds tool/perf/bounds/new-pins-f35ec4e.json --cells devsession:B1 --repeats 5` | ~15 min |
| 7 | New tree in depth, B1 series (10) | `run_matrix.py run --run-id <id>-s-b1 --tree f35ec4eb --bounds tool/perf/bounds/new-pins-f35ec4e.json --cells series:B1` | ~35 min |
| 8 | New tree in depth, B2 series (10) | `… --run-id <id>-s-b2 … --cells series:B2` | ~25 min |
| 9 | New tree in depth, B3 series (10) | `… --run-id <id>-s-b3 … --cells series:B3` | ~80 to 95 min |
| 10 | New tree in depth, B4 series (10) | `… --run-id <id>-s-b4 … --cells series:B4` | ~55 min |

- Rows 1 to 4 replace the lost "before" point.
- **Arm T (TL decision): `--config=budget16` exactly as each tree's `.bazelrc` has it**, "the capped configuration each tree ships". The caps differ, and every arm T table must say so: the multiplex `DartKernel` cap bites only on `OLD`, the singleplex `DartKernel=2` cap bites on both, and `DartFormat` is uncapped on both.
- Rows 7 to 10 run on `NEW` with the v4 bounds.
- The worker sweep (item 10, AC3) is designed after row 4. Under the new pins it should vary `--worker_max_instances=DartKernel` (singleplex) and `DartFormat`, not the multiplex flag ([evidence](../evidence/T-0089/step0-budget16-on-new-pins.txt)).
- Run every window from a worktree of `origin/main` that nothing else touches (TL), with a fresh `--run-id` per invocation.
- Every timed `run` refuses without `--tree`, and every timed run refuses while another Bazel server or simulator exists. During step 0 a server on the TL worktree's default output base was alive (pid 59699, workspace `orca/workspaces/mini-client/tang`, not started by `tool/perf`); it had exited by the end of step 0. Check `ps` for any `A-server.jar` before a window.
- The dev-session and app-memory tools make their own simulator and delete it, also on SIGTERM.
- If a job is killed, run `run_matrix.py revert-all` and re-run with a new `--run-id`; a re-run with the same id discards the old clone's edit state.

## Update 2026-12-04 (TL): the order of work, after the PO's decision
The PO: "Complete wave 5, then bump rules to latest available version. Then stop and start working on the profiling." Wave 5 is merged (144 packages, 84 features, 500 tests). The migration (T-0091) is in its fix round. So campaign 2 measures **the old pins against the new pins on the same tree**, and then profiles the new-rules tree in depth.

**Phase 1, now (no timed runs; other work is building):**
1. **Fix the `ab` mode (P-135)** before anything relies on it:
   - `--shared-machine` must probe the perf lock and refuse when another run holds it;
   - the summary pairs only records of this invocation;
   - a contaminated repeat is re-measured with a fresh variant, and a cell with fewer pairs than requested is inconclusive;
   - `run --cells ab` without options is rejected with a clear message;
   - a failed clone is cleaned up and reported as a failed cell.
2. **Isolation by construction.** A timed run never measures the checkout people work in. The `ab` mode already builds from two private clones; give clean, null and series cells the same option (`--tree <git ref>`: the runner makes its own clone of that ref under a run-owned directory, builds there, and removes it). Record the commit of the tree actually built in every record, read from the clone, and fail the run if it differs from the ref asked for. _Reason: on 2026-12-04 a review checked another branch out in the TL worktree during a window, and the run measured the wrong tree._
3. **Edits on a tree with committed generated code.** An edit to a generator input (E07 freezed field, E09 ARB string, E13 `.feature`) applies the source edit **and** runs `tool/gen.sh <package>`; the regeneration is timed and reported separately from the build. Revert restores the generated files too; apply then revert stays byte-identical.
4. **Expected rebuilt sets for a tree without codegen**, with P-132 (b)'s corrections. Write them for the old rules now, and for the new rules once T-0091 is on `main` (new mnemonics: `DartModuleCompilerKernel`, `DartModuleCompilerSnapshot`, `FlutterAssetsTool*`; `FlutterKernelCompile` only in profile and release).
5. **A B2 body edit that survives AOT** (P-132 c), so `gen_snapshot` is measured.
6. **Sampler classes for the new rules:** check `classes_v2.json` against the processes the new rules start (the module compiler, the assets tool); no more than 5 % of peak bytes in `other`.
7. **App memory at run time, the tooling:** on a task-owned simulator `mc-T-0089-perf` (created and deleted by the task; never a shared one), a script that installs and launches the app built by Bazel, walks a scripted journey (home → characters → a details page → search → settings → the catalogue → three generated flows → back), and samples the app process's `phys_footprint` at launch, after the journey and after 60 s idle. Debug and profile builds, three launches each. The Dart heap from the VM service where the mode allows it. The Simulator's own processes are reported separately. Prove the tooling on the current `main` (counts and footprints, not gated on a quiet machine).
8. **A dev-session cell:** with the Simulator and the app running, B1 E01 and E03 peak memory and times, against the same cells with nothing running (plan 04 B5 and §7).

**Phase 2, after T-0091 merges (TL-opened windows on AC, nothing else running):**
9. **Old pins against new pins, interleaved (ABBA):** `ab` with base = the last commit on the old pins and head = the migration merge, for B1 to B4 clean (arm D; B1, B3 and B4 also on arm T), null builds, null after restart, and the edit series E01, E03, E04, E07, E09 on B1 and B3. This replaces the "before" point that was lost.
10. **The new-rules tree in depth:** the full matrix of item 2 of the original scope, the `DartKernel` (or its successor's) worker-cap sweep with a proposed `budget16`, and the run-time and dev-session measurements of items 7 and 8 as timed, quiet-machine runs.
11. **The report:** a finding that sets old against new for build time, CPU, peak memory per class and null builds, then app memory at run time, then what limits a 16 GB machine now; the run summaries; the proposed `.bazelrc` change.

**Acceptance criteria, restated for the phases:**
- **T-0089-AC1:** items 1 to 6 with unit tests named `test_T_0089_AC1_*`; the rebuilt-set bounds are committed before the edit cells run.
- **T-0089-AC2:** item 9 complete, no contaminated cell aggregated, every record carrying the built commit.
- **T-0089-AC3:** the worker sweep and the proposed `.bazelrc` change, with all tests passing under it.
- **T-0089-AC4:** app memory at launch, after the journey and at idle: debug build on the simulator; profile and release need a device (Q-014, asked of the PO). `simctl list` before and after in the evidence. Debug-mode memory (JIT, the VM service on, asserts on) overstates what a release app uses; every table says so.
- **T-0089-AC5:** the dev-session cells against their quiet twins.
- **T-0089-AC6:** the finding and the run summaries; the gates pass.

## Merge of phase 1 (TL)
- 2026-12-04: `/code-review` (medium) on `origin/main...7dc43703` found 5 important robustness issues and 4 nits:
  - the emergency `revert-all` crashed on a plain file in `perf-out/`;
  - `appmem --tree` could not clean its own clone;
  - a re-run with the same id reused the previous clone's pre-images;
  - a SIGTERM left the simulator booted;
  - `appmem`, `regen-check` and `resolve` skipped the perf lock.

  One fix round (`d4e2698e`) fixed these plus two smaller items, with tests that send a real SIGTERM and check the simulator is deleted. The remaining nits are in P-143.
- TL decisions:
  - AC4 is debug-only on the simulator (the rules refuse a non-debug simulator app; devices are Q-014; Q-016 asks the PO);
  - the Simulator's own footprint is measured and reported apart from the app and Bazel.
- The marginal `test_T_0016_AC4_peak_rss_bounded_on_synthetic_large_log` now measures growth over a baseline, with a negative control (a whole-file reader fails it).
- Integrity checks passed: only `tool/perf/` and `documents/` changed; no test removed or skipped; no personal paths in `documents/perf`, F-0090 or the evidence.
- The TL merged `--no-ff` (`f5321cdf`, on top of the T-0091 merge). `tool/checks/tl_merge_gates.sh` on the merge result (with `--check --since origin/main`): every gate passes, 500/500, the `tool/perf` suite included; the tree is clean and HEAD did not move.
- **Tooling proofs, not results** (debug app on the simulator, shared machine): the app is about 140 MiB at launch and 190 to 210 MiB after the journey; the Simulator's own processes sum to about 5.65 GiB; one regeneration of a package after an edit takes 24 to 34 s.
- **Phase 2 plan** (the engineer's commands, in the task Log): `OLD` is `af2b5188`'s tree on the old pins (the first parent of the T-0091 merge is `f676eb0b`), `NEW` is the T-0091 merge `f35ec4eb` or later.
  - Step 0 (engineer, untimed): bounds and classes for the new rules, `regen-check` again.
  - Step 1 (TL, about 80 min): clean cells, old against new, ABBA.
  - Step 2 (TL, about 90 to 110 min): edits, null builds and restarts, old against new.
  - Step 3 (TL, about 10 min): app memory.
  - Step 4 (TL, about 25 min): the dev session.

  All on AC, lid open, from private clones.

## Merge of step 0 (TL)
- 2026-12-04: `/code-review` (low) on `origin/main...6091787f`: 3 issues. `resolve` treated any unknown label as an empty term; `classes_check.py --reclassify-all` could move a classified process into a catch-all, and keyed argv by pid alone. Fixed in one round (`cefd30c2`): a missing label now stops the resolve unless the bounds file declares it `expected_absent`; both bounds files re-resolved byte-identical; no reported `other` share changed.
- Integrity checks passed: only `tool/perf/` and `documents/` changed; no test removed or skipped; no personal paths.
- The TL merged `--no-ff` (`802f0ee0`). `tool/checks/tl_merge_gates.sh` on the merge result: every gate passes, 500/500, the `tool/perf` suite (169 tests) included; the tree is clean and HEAD did not move.
- **Phase 2 is run by the TL** from a dedicated worktree of `origin/main` that nothing else touches, on AC with the lid open: `OLD` = `f676eb0b`, `NEW` = `f35ec4eb`, the bounds `old-pins-f676eb0.json` and `new-pins-f35ec4e.json`. Arm T is `--config=budget16` as each tree ships it; the caps differ between the trees, and every arm T table says so.

## Phase 2 as far as it got, and the redirect (TL, 2026-12-09)
- **Window 1** (2026-12-04 23:13 to 2026-12-05 01:08, AC, a dedicated worktree, nothing contaminated): clean builds, `OLD` `f676eb0b` against `NEW` `f35ec4eb`, 2 ABBA pairs each, for B1 (arms D and T), B2 and B4 (arms D and T). Results in F-0089 §Old rules against new rules: the app build 0.57× and lint 0.53× the old wall time, the device build unchanged, peak memory about 0.7×.
- The B3 half of the window was killed by the 2-hour job limit: the first half took 115 minutes where 50 were estimated. A clean pair costs about 10 minutes of wall-clock time, because the cool-down and the quiet-machine wait dominate.
- Windows 2 and 3 (edits and null builds; app memory and the dev session) did not run.
- **PO, 2026-12-09:** update the rules, then "focus entirely on bazel test profiling". T-0093 does the update; T-0094 takes the test build. AC4 (app memory at run time) and AC5 (the dev session) are parked with their tooling merged and proven; Q-016 stays open.
