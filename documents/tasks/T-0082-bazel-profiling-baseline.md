# T-0082: Bazel profiling, campaign 1: a baseline of the current tree (P4-05/06 lite, K1-K11, O1/O4 quick)

| Field | Value |
|---|---|
| Status | Partial: merged 2026-11-28 `2fa2517c`; timed clean cells **PENDING (AC power)** |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015: `/code-review`, TL merge gates (harness unit tests included). The numbers are evidence, not tests |
| Branch | `fleet/T-0082-bazel-profiling-baseline` |
| Created | 2026-11-28 |
| Depends on | T-0016 (`tool/perf`: flags, env, lock, execlog, traceprof, sampler; F-0008) |
| Related | plan 04 (§3 build kinds, §4 KPIs, §5 scenarios, §6 protocol, §8 oracles, §10 upstream); plan 02 §6.3 (edit corpus, not built yet: P2-10) |

## PO decision (2026-11-28)
Feature work is paused (no Phase E batches) while we profile Bazel. Feature work resumes afterwards.

## Why
The app is the workload for stress-testing `ai_rules_dart` and `ai_rules_flutter`. We have built a lot and measured almost nothing. This campaign measures the **current tree**: 69 packages, 11 features, about 35k hand `source` LOC plus about 35k build-time generated LOC. That is roughly rung S0 by LOC and between S0 and S1 by package count. The goals are to:
- find where time and memory go per build kind and per mnemonic;
- set the noise floor;
- check cache portability and determinism quickly;
- produce a ranked hotspot list with candidate upstream issues.

Scaling exponents (K10) need more rungs and are **out of scope**. Record which numbers you expect to grow with size.

## Scope
- **In:**
  1. **Scenario runner, lite** (`tool/perf/run_matrix.py` or similar, Python 3.9 stdlib, `python3 -I`). It builds on `bench.py run`: lock, `env.json`, contamination checks, sampler.
     - Per cell, collect: wall time, CPU from `wait4`, BEP, JSON trace profile, exec log, and peak Σ`phys_footprint` per class.
     - Clean cells follow plan 04 §5.1/KD-8: `--batch` (or a fresh server), fresh output base, warm repository cache, **no disk cache**, committed lockfile.
     - Incremental cells: warm server; the warm-up null build must execute 0 actions; **each repeat uses a distinct edit variant**; edits are reverted at the end.
  2. **Edit set, lite** (P2-10's corpus doesn't exist yet). Write reversible scripted edits on real files for E01 (leaf body), E02 (leaf API), E03 (core body, e.g. `mc_prelude`), E04 (core API), E07 (freezed field), E09 (l10n string), E11 (asset), E13 (BDD scenario) and E16 (revert control, 0 actions).
     - Pick concrete targets and write each one's *expected* rebuilt set down **before** measuring (plan 02 §6.3 bounds), so precision and recall (K4) can be reported.
     - Apply and revert must leave the tree byte-identical.
  3. **Matrix, profile U, `.bazelrc` defaults** (arm D; add arm T `--config=budget16` for B1 C and B3 C only):
     - B1 (sim debug app), B2 (device AOT App.framework, KD-11; resolve the macro-private label), B3 (host tests `//...`), B4 (lint);
     - states C (×3), N, NR, and the edits above (×5; B2 edits ×3).
     - Start with a 10-repeat noise cell (B1 E01) to get CV per KPI (P4-06 AC1).
  4. **Memory.** Peak tree footprint per phase and per class (K7, K8), naming the top processes: TFA/`gen_snapshot`, `DartKernel`/`FlutterKernelCompile` workers, codegen pools, analyzer, the Bazel server JVM. Also the Bazel server heap after analysis (K9).
  5. **Disk (K11):** output base size per build kind, and repository cache size.
  6. **Oracles, quick:**
     - O1: a second clone at a different path sharing a disk cache builds B1 and B3 clean. Report the hit rate and the root cause of each miss category.
     - O4: two clean B1 builds and two clean B2 builds in different output bases. Compare first-party outputs byte for byte (signatures stripped), listing differing files.
  7. **Report.**
     - `documents/perf/runs/<id>.md` plus `<id>.json` (schema `mc-perf-run/1`, plan 04 §11.2, best effort). Raw data stays in git-ignored `perf-out/`, with SHA-256 hashes in the summary (KD-9).
     - A finding `F-0082-profiling-baseline.md` containing:
       - the KPI table against plan 04 §4's provisional S2 targets, noting that this is a smaller tree;
       - critical paths per build kind;
       - the **top 10 hotspots, ranked**, each with evidence (profile excerpt or exec-log stats) and a hypothesis;
       - which of plan 04 §9's experiment cards (X-01 to X-23) the data argues for first;
       - **candidate upstream issues** as a list. Create `documents/upstream/U-NNNN-*/` drafts (KD-13 skeleton, scrubbed of personal paths) for at most the 3 clearest. **Nothing is filed** (D12).
- **Exclusive windows (KD-4).** Timed runs hold the perf lock and refuse when a foreign Bazel server or Simulator exists. Other crew (T-0079, T-0080) may still be building when you start.
  - Build and unit-test the tooling first.
  - Then **ask the TL for a perf window**. The TL confirms when no other crew are running; don't poll in a loop. During a window you are the only Bazel user on the machine.
  - Discard contaminated runs, never average them.
- **Out:**
  - budget16 ballast (P4-04) and L2/L3;
  - B5 hot reload;
  - S4 synth and scaling fits (P4-10);
  - any optimisation landing in `.bazelrc` or the forks. Measure first (KD-1); proposals go in the finding;
  - CI (T-0081, paused).

## Acceptance criteria
- **T-0082-AC1:** the runner and the edits are unit-tested (`tool/perf/tests/`, names carrying `T_0082_AC1`): apply and revert are byte-identical, the warm-up check fails on more than 0 actions, distinct variants per repeat are applied, and contamination marks a run.
- **T-0082-AC2:** the noise cell (B1 E01 ×10) is recorded with CV per KPI and proposed gate thresholds of max(5 %, 3 × CV).
- **T-0082-AC3:** the matrix in Scope 3 is complete, with no contaminated cell in the summary. Each cell has wall time, CPU, peak footprint, actions executed, cache hits and the critical path, and each edit cell has rebuilt-set precision and recall against the bounds written down beforehand.
- **T-0082-AC4:** the O1 and O4 quick results are in the finding: hit rate, miss root causes, and the list of differing files.
- **T-0082-AC5:** the finding is in place with the ranked top 10 and the experiment recommendation, plus at most 3 upstream drafts, scrubbed. A personal-path scan of `documents/upstream/` is clean.
- **T-0082-AC6:** gates pass: `python3 -I -m unittest` in `tool/perf`; `test --lockfile_mode=error //...` is green; the lockfiles are unchanged; the tree is clean after all edits are reverted.

## Log
- 2026-11-28: Created and dispatched (TL), on the PO's call to pause feature work and profile Bazel first. T-0081 (CI speed) paused to free the slot and keep the machine quiet; T-0079 and T-0080 finish their current work.
- 2026-11-28 (Engineer): tooling built and unit-tested before any timed run:
  - `tool/perf/edits.py`: the edit set lite (E01, E02, E03, E04, E07, E09, E11, E13; E16 is a runner control). Targets: F = `trivia_quiz` (largest leaf feature by lib LOC, only the app depends on it), U = `mc_prelude`. Each edit's expected rebuilt set is written as plan 02 §6.3 bound terms (mnemonic group × `bazel query`) and was committed in `829ccbc4`, before any edit cell ran.
  - `tool/perf/run_matrix.py` (warm series, E16, clean `--batch` cells, O1 clones), `buildstats.py` (BEP, trace, exec log), `oracles.py` (O1 root causes, O4 diff), `report.py` (`mc-perf-run/1` summary), `classes_v2.json`; `sampler.py` gained an additive `keep_argv` option (top processes per class).
  - Smoke runs (untimed, contaminated by other crew's servers by design, never reported): every edit builds and tests green in every build kind (B3: 247/247 under each edit); contamination detection, discard-and-redo and revert all worked. Smoke found that Bazel 9.3.0 crashes at `--batch` shutdown with live multiplex workers (exit 37 after a successful build), so clean cells use a fresh server per repeat (plan 04 allows either).
- 2026-11-28 (Engineer): perf window opened by the TL; merged `origin/main` (`5d07b8ba`) first, measuring `d510bc95`. Run `20261128T1642-S0-N-d510bc9`; expected sets re-resolved on that tree from the committed terms (`expected.json` SHA-256 `c68f5107…`).
  - Chunk 1 (B1 series incl. the B1 E01 ×10 noise cell, B2, B4): done, 1 repeat discarded (Spotlight `corespotlightd` at 1.18 cores) and redone.
  - The runner's client wall was quantised to its 1 s poll; fixed in `217f626c`, and the report uses BEP `wallTimeInMs` + the trace's `Launch Blaze` (exact) for every cell.
  - Chunk 2: B3 clean, N, NR, E01, E02 valid; **the Mac then switched to battery power**, so three B3 E03 repeats were marked `power`-contaminated and the series stopped (plan 04 §6.1). E16 B1 and B3: 10/10 pass (0 spawns executed, all disk-cache hits); a count, valid regardless of power. Paused for the TL to restore AC power.
- 2026-11-28 (Engineer): PO said proceed on battery (TL relayed). Added a counts-only mode (`--counts-only`: real lock, no power refusal, every record flagged, timings never reported, no builds below 30 % battery). On battery: the O4 pairs (B1, B2 clean ×2), B3 E03 to E13 ×1 for the rebuilt sets, and O1 (two clones, B1 and B3). Battery 98 % → 80 %.
  - Results:
    - O1: 100 % hits (754/754, 2,656/2,656);
    - O4: B1 2,867 and B2 1,292 first-party files identical;
    - every B3 edit keeps 247/247 tests green.
  - Run summary written (`documents/perf/runs/20261128T1642-S0-N-d510bc9.{md,json}`, 195 KB). F-0082 has the KPI table, critical paths, memory, noise, K4, oracles, the ranked top 10 and the experiment order. Upstream drafts: U-0001 (with a passing upstream-pinned repro), U-0002, U-0003.
  - Gates:
    - `python3 -I -m unittest discover -s tests` in `tool/perf`: 63 run, OK (1 pre-existing skip, T-0016 AC5).
    - One T-0016 test (`test_T_0016_AC3_env_json_has_all_fields`) failed because `bench.py env` ran the Homebrew `bazel` (9.2.0), which refuses inside a repo pinned to 9.3.0. Fixed in the tool, not the test: `env.capture` now uses the checkout's `tool/bazelw` when asked for plain `bazel`.
    - `tool/bazelw test --lockfile_mode=error //...`: 247/247 pass.
    - Lockfiles, `.bazelrc`, forks and feature code are unchanged against `origin/main`; the tree is clean.

- 2026-11-28 (Engineer): review fix round (`/code-review` on `40216074`, 8 important issues; Python only, no Bazel):
  1. records store `wall_precise_s`, `launch_s`, their `dir` and `timing_valid`; every invocation gets a fresh directory (`-aN`); the report verifies old records' directories against their BEP wall and takes the demanded set from the record;
  2. `keep_bundles` replaces an earlier copy;
  3. every measured build must exit 0 and leave an exec log (`require_ok`); the report drops failed records;
  4. an empty exec log in a `keep_outputs` cell no longer raises;
  5. `run` exits 1 when a cell group fails;
  6. a run refuses to start while another run's edit state exists or a corpus file is modified without a recorded pre-image;
  7. O4 `identical` also requires equal file and bundle sets;
  8. helper exemption is an exact executable allowlist on the real path (`proc_pidpath`), with per-interval rates recorded.
  - Nits fixed while there: the O1 scrub replaces the longest root first; `--classify` sorts variants numerically.
  - Re-validation (F-0082 §Re-validation): no kept record has a non-zero exit; O4 still identical under the strict rule; only CoreSimulatorService, `ibtoold`, `trustd` and one simulator-platform helper were exempted, judged genuine. One reported number changed: B3 warm clean 158.1 → 157.3 s (issue 1: its launch interval had come from the battery run's trace).

## Outcome
**Status: Partial.** Every cell needed for the analysis is done. The timed cells listed below are **PENDING (AC)**: the Mac lost AC power during the window and did not get it back. The TL resumes this task for them.

| AC | Evidence |
|---|---|
| T-0082-AC1 | Fix round: `tool/perf/tests/test_t0082_fix_round.py`:<br>- issue 1: `test_T_0082_AC1_rerun_gets_a_fresh_directory`, `…_old_record_is_not_read_through_an_overwritten_directory`, `…_counts_only_records_are_never_averaged_with_timed_ones`, `…_demanded_set_comes_from_the_record`, `…_record_stores_its_directory_and_timing_validity`;<br>- 2: `…_keep_bundles_replaces_an_earlier_copy`;<br>- 3: `…_a_failed_build_is_never_valid`, plus `test_T_0082_AC1_crashed_null_build_fails_the_series` in the runner tests;<br>- 4: `…_empty_exec_log_in_a_keep_outputs_cell`;<br>- 5: `…_run_exits_non_zero_when_a_cell_fails`;<br>- 6: `…_leftover_edits_refuse_a_new_run`;<br>- 8: `test_T_0082_AC1_ide_tools_and_a_foreign_xcodebuild_are_contamination`;<br>- nit: `…_classify_picks_variants_in_numeric_order`.<br>Earlier, `tool/perf/tests/test_t0082_ac1_runner.py`:<br>- apply/revert: `test_T_0082_AC1_apply_then_revert_is_byte_identical`, `…_variants_are_distinct_and_never_accumulate`, `…_two_edits_on_one_file_share_the_original_pre_image`, `…_crashed_run_reverts_from_the_state_file`;<br>- warm-up check: `test_T_0082_AC1_null_build_with_actions_fails_the_series`, `…_warm_up_null_build_with_actions_aborts_and_reverts`;<br>- distinct variants: `test_T_0082_AC1_each_repeat_applies_a_distinct_variant`;<br>- contamination: `test_T_0082_AC1_mid_run_intruder_marks_the_build_contaminated`, `…_contaminated_repeat_is_discarded_and_redone_with_a_new_variant`, `…_foreign_process_above_one_core_marks_contamination`, `…_battery_power_marks_the_build_contaminated`.<br>Log: `documents/evidence/T-0082/unittest.log` |
| T-0082-AC2 | F-0082 §Noise floor and the run summary's Noise section (B1 E01 ×10; CV per KPI; thresholds max(5 %, 3 × CV)) |
| T-0082-AC3 | **Partial.** In `documents/perf/runs/20261128T1642-S0-N-d510bc9.md` (no contaminated cell aggregated), and F-0082:<br>- done: the B1, B2 and B4 warm series, B3 warm clean, N, NR, E01 and E02, all ×n with wall, CPU, peak, spawns, cache hits and critical path;<br>- B3 E03, E04, E07, E09, E11 and E13 rebuilt sets ×1 (counts only);<br>- E16.<br>**PENDING (AC):** B3 E03 to E13 timings ×5; C ×3 for B1, B2, B3 and B4 on arm D, and for B1 and B3 on arm T; bare against instrumented null builds (B1) |
| T-0082-AC4 | F-0082 §Oracles: O1 hit rate 100 %, 0 misses (so no root causes); O4: no differing files (B1 2,867 files plus the `.ipa`, B2 1,292). Tests: `tool/perf/tests/test_t0082_oracles.py` (`test_T_0082_AC4_o1_traces_a_miss_to_a_non_deterministic_producer`, `…_o1_names_argv_and_source_leaks`, `…_o4_lists_differing_files_and_ignores_signatures`); fix round: `test_T_0082_AC4_o4_is_not_identical_when_file_sets_differ` (issue 7) and `…_o1_scrub_replaces_the_longer_root_first` (nit) |
| T-0082-AC5 | `documents/findings/F-0082-profiling-baseline.md` (ranked top 10, experiment order); `documents/upstream/U-0001-codegen-flutter-closure-reads-sources/`, `U-0002-codegen-worker-pool-per-shim/`, `U-0003-per-target-symlink-staging/`. Personal-path scan (`/Users/`, the user name) of `documents/upstream/` and `documents/perf/`: clean |
| T-0082-AC6 | `documents/evidence/T-0082/unittest.log` (78 tests OK after the fix round, 1 pre-existing skip), `documents/evidence/T-0082/test-lockfile-error.log` (247/247). Lockfiles unchanged; `git status` clean; `tool/perf/edits.py verify-reversible` OK; every series ends with a 0-spawn null build on the reverted tree |

**Pending (AC), about 1.5 h in one window:**
```
python3 -I tool/perf/run_matrix.py run --run-id 20261128T1642-S0-N-d510bc9 --cells series:B3 --edits E03 E04 E07 E09 E11 E13
python3 -I tool/perf/run_matrix.py run --run-id 20261128T1642-S0-N-d510bc9 --cells clean:B1:D clean:B1:T clean:B2:D clean:B4:D nbare:B1
python3 -I tool/perf/run_matrix.py run --run-id 20261128T1642-S0-N-d510bc9 --cells clean:B3:D clean:B3:T
python3 -I tool/perf/report.py tool/perf/perf-out/20261128T1642-S0-N-d510bc9 --o1 --o4 --classify --archive --out documents/perf/runs
```
Then fill the PENDING rows of F-0082. The B3 series re-run also repeats B3's clean, N and NR, which adds repeats on the same tree.

**Test integrity:** no test deleted, skipped or weakened, and no `// ignore:`. One T-0016 test was failing for an environmental reason; the tool was fixed (above), not the test.
**Follow-ups (for `pending-work.md`, TL):**
- correct the K4 bounds (dependents' import check, format and fix; library tags; debug assets);
- B2 body edits that survive AOT;
- three warm-up variants for codegen series (`bench_version` 3);
- a standalone repro for U-0002 and U-0003;
- a Bazel issue for the `--batch` exit 37.

## Merge (TL)
- 2026-11-28: `/code-review` (medium) on `origin/main...40216074` found 8 important harness issues and 2 nits. All were fixed in one round (`3fa3b7ad`, 16 new unit tests):
  - failed builds recorded as valid;
  - re-runs mixing old records with new raw files;
  - an O4 verdict that ignored one-sided files;
  - an over-broad contamination exemption;
  - leftover edits;
  - the exit code;
  - two crashes.
- Re-validation changed one number: B3 warm clean is 157.3 s, not 158.1 s. O4 holds under the stricter rule, and no kept record has a non-zero exit.
- Integrity checks passed. Nothing outside `tool/perf` and `documents/` changed, no test was deleted or skipped (the one skip is T-0016's deferred AC5), and `documents/upstream/` has no personal paths.
- The TL merged `--no-ff` (`2fa2517c`) **as a partial result**, so the finding, the run report, the drafts and the harness are on `main`. Gates on the merge:
  - `tool/perf` unit tests: 78 pass;
  - 247/247 with `--lockfile_mode=error`, lint, `mc_arch_check`, the sim build, the format gate and provenance pass;
  - mcgen gates pass (420 tests), and every `--check` is clean;
  - the tree is clean.
- **Still open (AC3):** the timed cells in the Outcome need one window on AC power, about 1.5 h. The Mac stayed on battery for the rest of the day. The TL resumes the engineer for them; the task closes when F-0082's PENDING rows are filled.
- Follow-ups are filed as P-132. U-0001 to U-0003 are in the upstream index.
