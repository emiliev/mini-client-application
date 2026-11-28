# T-0082: Bazel profiling, campaign 1: a baseline of the current tree (P4-05/06 lite, K1-K11, O1/O4 quick)

| Field | Value |
|---|---|
| Status | In Progress |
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
