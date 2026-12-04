# T-0089: Profiling campaign 2: build time and memory without Bazel codegen, app memory at run time, and a dev session

| Field | Value |
|---|---|
| Status | In Progress: **phase 1 merged** 2026-12-04 `f5321cdf` (harness); next: bounds and sampler classes for the new rules, then the TL's timed windows on AC (phase 2) |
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

### Phase 2 commands (for the TL; AC power, nothing else running, run from a worktree nothing else uses)
`OLD` = the last commit on the old pins (the first parent of the T-0091 merge); `NEW` = the merge commit. Estimates are for a quiet machine, scaled from F-0089 and the untimed regeneration (about 25 s per E07/E09 variant).
1. **Before that, on `NEW` (Engineer, untimed):** resolve and commit the bounds for the new rules, extend the bounds' groups and the sampler classes for them, and re-run `regen-check`. Then:
   `python3 -I tool/perf/run_matrix.py resolve --run-id <id>-resolve-new --tree NEW --out tool/perf/bounds/new-pins-<sha7>.json`
   This takes about 10 min.
2. **Old against new, clean cells (item 9), about 80 min:** 7 cells × 2 pairs × 2 sides, plus a 60 s cool-down each:
   `python3 -I tool/perf/run_matrix.py ab --run-id <id>-ab-clean --base OLD --head NEW --no-control --builds --clean B1:D B1:T B2:D B3:D B3:T B4:D B4:T --clean-pairs 2`
3. **Old against new, warm cells (item 9), about 90 to 110 min:**
   `python3 -I tool/perf/run_matrix.py ab --run-id <id>-ab-warm --base OLD --head NEW --no-control --builds B1 B3 --edits E01 E03 E04 E07 E09 --pairs 4 --null-pairs 4 --nr-pairs 3 --clean`
   - B1 takes about 20 min and B3 about 70 min; E03 and E04 re-run several hundred test spawns on B3.
   - Steps 2 and 3 are separate invocations, because one background job is capped at 2 h.
4. **App memory at run time (item 10, AC4), about 10 min:**
   `python3 -I tool/perf/appmem.py run --run-id <id>-appmem --tree NEW --launches 3 --idle-s 60 --screenshots`
5. **Dev session (item 10, AC5), about 25 min with 5 repeats:**
   `python3 -I tool/perf/run_matrix.py run --run-id <id>-dev --tree NEW --bounds tool/perf/bounds/new-pins-<sha7>.json --cells devsession:B1 --repeats 5`
- Every timed `run` refuses without `--tree`.
- A run refuses while any other Bazel server or simulator exists. The dev-session and app-memory tools make their own simulator and delete it.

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
