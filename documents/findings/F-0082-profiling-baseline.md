# F-0082: Bazel profiling campaign 1, a baseline of the current tree

- **Date:** 2026-11-28
- **Author:** crew: Engineer (T-0082)
- **Type:** Benchmark
- **Related:** T-0082, plan 04 (§3 to §6, §8, §9.2, §10, §11.2), plan 02 §6.3, T-0016, F-0008, F-0007, F-0028, ADR-0015

## Summary
On a tree about the size of S0, the build is already far over plan 04's **S2** memory targets, and the dev loop misses its S2 time targets for core edits. Almost all of the excess comes from **code generation**, and from how the rules **stage files**:
- **Codegen.**
  - Codegen actions list every transitive source of their deps as inputs (U-0001). A body-only edit in `mc_prelude` re-runs 108 codegen actions whose output does not change. B1 E03 precision is **0.05**; the edit takes 18.8 s against a 6 s target.
  - Seven builder shims are seven worker keys, so **21 to 26 resident codegen workers** hold **8.2 to 9.9 GiB** (U-0002). Clean-build tree peaks are 13.6 GiB (B1) to 22.2 GiB (B4); the target is ≤ 8 GiB.
  - The 21 codegen targets whose closure reaches Flutter run without analyzer summaries. Their actions (4 to 9 s each, go_router 8.9 s) sit on the critical path of every edit.
- **Staging.** **97.6 % of all actions are per-file `Symlink`s**: 90k in B1, 710k in B4 (U-0003). A null build therefore takes 3.3 to 4.0 s with 0 actions to run; the target is ≤ 1 s.

Correctness is clean:
- **O1:** 100 % cache hits across two clones that differ in path, path length, `TMPDIR`, `TZ` and `LANG`.
- **O4:** every first-party output is byte-identical across output bases.
- **E16:** 10/10 controls pass.
- **Recall:** every recall gap is a bound error, not a stale output (§K4).

Cells still to measure on AC power are marked **PENDING (AC)**.

## Method

### Tree and machine
- Tree: 69 packages, 11 features, about 35k hand `source` LOC plus about 35k build-time generated LOC
  (roughly S0 by LOC, between S0 and S1 by packages). Plan 04's targets are for S2 (169 packages,
  ~634k LOC); every comparison below is against S2 targets on a much smaller tree.
- Machine: Apple M4 Pro, 14 cores (10 P + 4 E), 48 GB, profile U, arm D (workspace `.bazelrc`), plus
  arm T (`--config=budget16`, `-Xmx3g`) for B1 C and B3 C.

### Build kinds (plan 04 §3.2)
| ID | Command (all with `--lockfile_mode=error`) |
|---|---|
| B1 | `build --config=sim //app/mini_client:mini_client_ios` |
| B2 | `build --config=device //app/mini_client:__mini_client_ios_app_framework` (KD-11; the macro-private label exists at this pin) |
| B3 | `test --build_tests_only --test_tag_filters=-ios_integration,-app //...` (247 tests; none carry either tag) |
| B4 | `build --config=lint //...` |

### Instruments per invocation
`--profile` (JSON trace, `--noslim_profile`, target labels, worker data), `--build_event_json_file`,
`--execution_log_json_file --noexecution_log_sort` (KD-7 allows JSON at S0; there is still no compact
log converter, F-0008), `--explain` on incremental cells, and the T-0016 sampler at 250 ms
(Σ`phys_footprint` and ΣRSS of the client plus server tree, per class from `classes_v2.json`).
CPU: `wait4` rusage of the client tree for `--batch` cells; for warm cells the growth of the server
tree's CPU (own plus reaped children, over live processes) plus the client's `wait4`.

### States (plan 04 §5.1, KD-8)
- **C:** `--batch`, fresh output base, warm shared repository cache, `--disk_cache=` (off),
  committed lockfile. ×3, 60 s cool-down (and load < 2) between repeats.
- **Warm series**, one server per build kind: a clean build (unmeasured), **N** ×5 (the first is the
  warm-up check: it must execute 0 spawns, else the series fails), **NR** ×3 (`shutdown`, null build,
  then `bazel info used-heap-size-after-gc`), then per edit one unmeasured warm-up variant and 5
  measured variants (B2: 3; B1 E01: 10, the noise cell). Each variant has content no earlier build of
  the series saw, so no repeat can hit the action cache (KD-8). Edits are cumulative within a series
  and all reverted at its end; the reverted tree must then give a 0-spawn null build.
- **E16** (B1, B3): with a private fresh disk cache, apply E01, build, revert, build: the second build
  must execute 0 spawns.

### Edit set lite (plan 02 §6.3; `tool/perf/edits.py`)
F = `trivia_quiz` (the largest leaf feature by lib LOC, 3,406; only its wiring and the app depend on
it). U = `mc_prelude`.

| Edit | Change (variant k) | File |
|---|---|---|
| E01 leaf body | `assert('mc-perf E01 vk'.isNotEmpty);` in `TriviaPlayBloc.close()` (the bloc logs nothing, so an always-true statement stands in for P2's log string) | `trivia_play_bloc.dart` |
| E02 leaf API | `this.mcPerfVk = 0` named parameter plus a documented field on `TriviaQuizFlow` | `trivia_quiz_flow.dart` |
| E03 core body | `assert(...)` in `Result.fromAsync` | `mc_prelude/lib/src/result.dart` |
| E04 core API | a new public `Result.mcPerfTapk(...)` method | same file |
| E07 freezed field | `@JsonKey(name: 'mcPerfVk') String? mcPerfVk` on `QuestionDto` (`includeIfNull: false`, so the contract round-trip holds) | `trivia_dto.dart` |
| E09 l10n string | `en` value of `triviaQuitMessage` (asserted by no test) | `trivia_quiz_en.arb` |
| E11 asset | a `tEXt` chunk in a placeholder PNG: new bytes, identical pixels, so goldens stay green | `mc_fixtures_media/assets/characters/023.png` |
| E13 BDD scenario | a new scenario reusing existing steps | `trivia_quiz_timer.feature` |

Apply and revert are byte-identical (unit-tested; the tree hash is checked after every series).

### Expected sets and K4
The bounds were written as terms (mnemonic group × `bazel query`) and committed (`829ccbc4`) before
any edit cell ran. `resolve` expands each term into (mnemonic, label) pairs and intersects them with
the build kind's `aquery` graph. Two interpretations, both decided before measuring:
- **t(X)** is read transitively: every test whose closure contains X. A body edit changes X's kernel
  bytes, so every test that links it re-links and re-runs (P2's E03 row says the same).
- **K{X}** is `DartKernel`, `DartAnalyzerSummary` and `DartImportCheck` of X's libraries, including the
  `_stage` libraries that list the file.

At report time the bounds are also intersected with the spawns the series' own clean build executed
(an action the build kind never demands, such as analyzer summaries under B1, cannot re-run).
Precision = |O∩E_hi| / |O|, recall = |O∩E_lo| / |E_lo|, over first-party (mnemonic, label) pairs.

## Results
Run `20261128T1642-S0-N-d510bc9` (summary: [`documents/perf/runs/20261128T1642-S0-N-d510bc9.md`](../perf/runs/20261128T1642-S0-N-d510bc9.md) and `.json`, schema `mc-perf-run/1`; raw data in the git-ignored `tool/perf/perf-out/`, 1,863 files, SHA-256 `571c307a…` in the summary). Measured on `d510bc95` (`origin/main` `5d07b8ba` plus this branch's tooling).

**Validity.**
- Timed cells ran on AC power, in an exclusive window: no other Bazel server, no Simulator, load below 2 at the start.
- Discarded and never averaged:
  - one B1 E04 repeat, when Spotlight (`corespotlightd`) used 1.18 cores;
  - three B3 E03 repeats, when the Mac switched to battery partway through B3.
- Cells run on battery after that are **counts only** (spawn counts, cache hits, bytes). Their timings are not reported:
  - B3 E03 to E13 (×1),
  - the O4 pairs,
  - O1.
- Wall times are BEP `wallTimeInMs` plus the trace's `Launch Blaze` interval. The runner's own client clock was rounded up to its 1 s poll until `217f626c`, so it is not used.

### KPI table against plan 04 §4 (provisional **S2** targets; this tree is about S0)
| KPI | Measured | S2 target | Note |
|---|---|---|---|
| K1.1 clean B1 | 73.6 s (n = 1, fresh server) | ≤ 8 min | C ×3 **PENDING (AC)** |
| K1.2 clean B2 | 68.4 s (n = 1) | ≤ 10 min | C ×3 **PENDING (AC)** |
| K1.3 clean B3 / B4 | 157 s / 94.4 s (n = 1) | ≤ 12 / ≤ 8 min | C ×3 and arm T **PENDING (AC)** |
| K1.4 clean CPU | B1 819 s, B2 514 s, B3 1,256 s, B4 945 s | baseline | server tree growth plus client |
| K2.1 null, warm | B1 3.35 s, B2 3.27 s, B3 3.75 s, B4 4.00 s; **0 spawns** | ≤ 1.0 s; 0 | **miss** (H3); instrument share **PENDING (AC)** (bare vs instrumented) |
| K2.2 null after restart | B1 7.75 s, B2 6.96 s, B3 12.5 s, B4 13.5 s; 0 spawns | ≤ 30 s | met |
| K3.1 B1 E01 / E02 / E03 / E04 | 8.14 / 8.15 / **18.8** / 19.6 s | ≤ 4 / 6 / 6 / 60 s | E01 to E03 miss (H1, H4) |
| K3.1 B1 E07 / E09 / E11 | 8.39 / 7.80 / 4.00 s | ≤ 12 / 5 / 4 s | E09 miss |
| K3.2 B2 E01 | 15.1 s | ≤ 3 min | met. AOT was cut off (the edit is an `assert`; see H10) |
| K3.3 B3 / B4 E01 | 19.8 s / 8.68 s | ≤ 15 / 5 s | miss |
| K4 rebuilt sets | precision 0.04 to 1.00; recall against the written bounds 0.50 to 1.00 | recall 1.00, precision ≥ 0.95 | §K4 |
| K5 O1 hit rate | **100 %** (B1 754/754, B3 2,656/2,656), 0 misses | ≥ 99.5 % | met |
| K6 O4 | **identical**: B1 2,867 files (and the `.ipa`), B2 1,292 files | 100 % | met |
| K7 peak Σfootprint, dev loop | B1 E01 5.3, E03 9.1, E04 10.6 GiB | B16: ≤ 6.0 GiB | **miss** on core edits (arm D) |
| K7 peak, whole repo | clean B3 21.2, B4 22.2 GiB | B16: ≤ 8.0 GiB | **miss** (arm D); arm T **PENDING (AC)** |
| K8 per class | §Memory | §4.2 | codegen Σ far over 2 GiB |
| K9 analysis | NR "Load and analyze": B1 3.3 s, B2 2.6 s, B3 7.5 s, B4 8.1 s; heap after GC 220 / 188 / 417 / 469 MB | ≤ 30 s; ≤ 1.5 GiB | met; the server's footprint is not (§Memory) |
| K11 disk | output base B1 0.71, B2 0.30, B3 1.54, B4 1.62 GiB; disk cache after B1 + B3, 2 clones: 1.35 GiB; growth per E01 18 to 33 KiB per build | ≤ 15 / 30 / 6 GiB / 50 MiB | met; the repository cache is 11 GiB (shared, many SDK versions) |

**Will grow with size:**
- the action count, and the Symlink share (targets × closure files: super-linear);
- the null build (proportional to the action count);
- the inputs of Flutter-closure codegen (closure size);
- the codegen re-runs on a core edit (codegen targets in R(U));
- test time (number of tests);
- FKC and `gen_snapshot` (whole-program LOC);
- server heap and footprint.

The number of codegen worker processes is bounded (keys × 4), but each worker's footprint grows with its closure.

### Critical paths (clean builds and key edits)
| Build | Critical path | Largest components |
|---|---|---|
| B1 clean | 49.2 s of 73.6 s | go_router codegen `commerce_wiring:_store_routes_go_router_part` 18.2 s; `analyzer.kmod [for tool]` 11.9 s; injectable aggregate 3.0 s; more exec-config tool kernels |
| B2 clean | 53.6 s | go_router codegen 15.7 s; `analyzer_summary [for tool]` kernel 9.0 s + AOT snapshot 6.2 s; FKC 7.8 s; `gen_snapshot` 5.8 s |
| B3 clean | 78.6 s | `characters_search:bdd_test` run 36.0 s; `flutter.flutter.kmod` (the framework as a kernel module) 26.5 s |
| B4 clean | 56.2 s | go_router codegen 15.3 s; `analyzer.kmod [for tool]` 9.4 s; an injectable shard 8.6 s |
| B1 E01 | 4.6 s of 8.1 s | the wiring's `trivia_quiz_navigator_impl` injectable shard 3.9 s |
| B1 E03 | 14.0 s of 18.8 s | wiring injectable shards 9.0 s and 4.5 s |
| B2 E01 | 11.8 s | FKC 7.2 s; wiring shard 4.2 s |
| B3 E01 | 15.1 s | `sign_in_guard_app_test` run 8.0 s; wiring shard 6.7 s |

The rest of each wall, 3 to 4 s in every warm build, is the execution-phase walk over the action graph: a null build spends 3.2 to 3.8 s in "Build artifacts" with nothing to run, and 0.02 s analysing.

### Per mnemonic (clean builds, Σ spawn execution time)
| | B1 (635 s) | B2 (323 s) | B3 (1,391 s) | B4 (1,012 s) |
|---|---|---|---|---|
| DartCodegen | 215 s (34 %) | 199 s (62 %) | 273 s (20 %) | 283 s (28 %) |
| DartKernel | 157 s (25 %) | 49 s (15 %) | 330 s (24 %) | 404 s (40 %) |
| TestRunner | | | 481 s (35 %) | |
| CppCompile (engine and plugin glue) | 143 s (22 %) | | | |
| DartAggregateCodegen | 27 s | 26 s | 31 s | 30 s |

Codegen per shim in B1 clean:

| Shim | Spawns | Time | Median inputs |
|---|---|---|---|
| injectable shards | 54 | 99.7 s | 1,156 |
| go_router | 10 | 89.4 s (8.9 s each) | 5,210 |
| freezed | 49 | 13.9 s | 1,107 |
| injectable aggregate | 18 | 26.7 s | 707 |
| combine | 27 | 0.7 s | 518 |
| json_serializable | 9 | 6.2 s | 626 |
| retrofit | 8 | 5.2 s | 1,015 |

### Memory (K7, K8; Σ`phys_footprint`, sampler at 250 ms, max over repeats)
| Cell | Tree peak | Σ per class at its own peak | Largest single process |
|---|---|---|---|
| B1 clean | 13.6 GiB | codegen 8.3, kernel_worker 3.7, server 2.1, native 1.5 GiB | server 2.1 GiB, codegen 792 MiB, kernel_worker 783 MiB |
| B2 clean | 12.7 GiB | codegen 8.2, kernel 1.9, server 1.4, frontend_server 0.8 GiB | `gen_snapshot` 248 MiB, `frontend_server` 763 MiB |
| B3 clean | 21.2 GiB | codegen 9.5, kernel_worker 5.7, server 3.5, flutter_tester 1.5, analyzer 1.6 GiB | server 3.5 GiB, `flutter_tester` 493 MiB |
| B4 clean | 22.2 GiB | codegen 9.6, kernel_worker 6.9, server 4.0, analyzer 1.8 GiB | server 4.0 GiB, a DartKernel multiplex worker 2.0 GiB (BEP) |
| B1 E03 | 9.1 GiB | codegen 7.3 GiB | |
| B1 NR (after restart) | 1.35 GiB | server only | |

BEP worker metrics agree:
- B1 clean: 22 `DartCodegen` workers, Σ 8,426 MiB, the largest 760 MiB; 4 aggregate workers, Σ 1,092 MiB.
- B4 clean: 26 `DartCodegen` workers, Σ 9,394 MiB.

The workers stay resident after a build: the null builds that follow a clean build still peak at 13.5 GiB (B1) to 21.0 GiB (B4), the clean level. After a server restart, an E01 edit peaks at 5.3 GiB (B1), already 4 GiB of it codegen workers. Plan 04 §4.2 caps codegen at Σ ≤ 2 GiB and the server at ≤ 4 GiB at S2; the server is at 4.0 GiB already at S0.

### Noise floor (P4-06 AC1; B1 E01 ×10)
| KPI | CV, all 10 | CV, repeats 4 to 10 | Proposed gate threshold max(5 %, 3 × CV) |
|---|---|---|---|
| wall | 9.9 % | 1.5 % | **5 %** with 3 warm-up variants (30 % without) |
| CPU | 4.5 % | 1.4 % | **5 %** |
| peak Σfootprint | 9.5 % | 9.0 % | **27 %** (the 250 ms sampler and which workers happen to be resident) |
| spawns executed | 0 % | 0 % | exact (deterministic gate) |

The first three measured variants are about 25 % slower: codegen execution takes 10.8 to 11.9 s against 9.1 to 9.7 s afterwards. The shims run as JIT kernel snapshots (`shim.dill`) and warm up over the first builds.

**Recommendation:** three unmeasured warm-up variants per codegen-heavy series (`bench_version` 3). For memory, gate on the per-process lifetime maximum (`ri_lifetime_max_phys_footprint`, already sampled) rather than the tree sum at a 250 ms sample.

### K4: rebuilt sets
The full table is in the run summary. Precision:
- **1.00** for every API edit: E02, E04 and E07 in B1, B2, B3 and B4. E11 (asset) and E13 (BDD) are 1.00 too.
- Body edits:
  - E01: 0.41 (B1), 0.29 (B2), 0.82 (B3), 0.74 (B4).
  - E03: **0.05 (B1), 0.04 (B2)**, 0.73 (B3), 0.59 (B4).
  - E09: 0.75 (B1).
- Every over-rebuilt action is a `DartCodegen` spawn (plus one TestRunner, explained below). Comparing inputs with the clean build classifies all 108 extra spawns of B1 E03, and the 10 of E01, as "**reads the edited file directly**": H1 and H5. They are not spurious (no action key is unstable) and they are not cascades: the codegen outputs are byte-identical (U-0001).
- E09 (ARB) re-runs the wiring's go_router part and navigator shard, because the generated `trivia_quiz_l10n*.dart` sources are among their inputs.
- `architecture_test` lists the feature's pure sources as data, so it legitimately re-runs on E02 and E07. That is a bound gap.
- B3 E09 re-runs `//tool/l10n_check:workspace_gate_test`, which reads every ARB. That is a bound gap too.

**Recall** against the bounds as written is 0.50 to 1.00. Every expected action that did not re-run is in one of these categories:

| Category | Why it cannot re-run | Edits |
|---|---|---|
| `DartImportCheck`, `DartFormat`, `DartFix` of a dependent | they read only their own target's sources; the bounds wrongly applied K and Az to D1 and R | E02, E04, E07 |
| `FlutterExtractLibraryTags` | one constant output for every test (`85473056…`) | all B3 and B4 |
| `FlutterIOSDebugAssets` | rules_flutter splits debug assets from kernel by design and has no kernel input (`flutter/tests/ios_split_debug_assets_test.bzl`) | B1 Dart edits |
| `DartKernelLink` or `TestRunner` of a test that never reaches the edited library | the link output is byte-identical (checked for `trivia_quiz:contract_test`, `564728d1…` before and after E01), so the test result is still valid | B3 E01, E03, E04, E09 |
| `FlutterAotMacho` and retag after FKC | E01 and E03 add an `assert`, which product mode strips, and E04 adds a method nothing calls, which TFA removes. The FKC dill is identical, so `gen_snapshot` is cut off. This is correct behaviour; to measure `gen_snapshot`, B2 needs a body edit that survives AOT | B2 E01, E03, E04 |
| one `DartKernel` of a direct dependent | `unused_inputs_list` cut-off: that library does not use `Result` | E04 B3, B4 |

With the first three categories set aside (a post-hoc correction, stated as such), recall is 1.00 in every B1 cell and 0.94 to 1.00 elsewhere. With all six it is 1.00 everywhere.

Bazel re-runs any action whose declared inputs changed, so a missing action means unchanged inputs. A stale output would need an undeclared input, which O3 checks; O3 was not run in this campaign. The bounds file should be corrected (pending-work candidate) before K4 becomes a gate.

### Oracles (quick)
- **O1** (clone B at a path of different length, other `TMPDIR`, `TZ=Pacific/Kiritimati`, `LANG=de_DE.UTF-8`, a shared fresh disk cache):
  - B1: 754/754 cacheable spawns hit;
  - B3: 2,656/2,656 hit, test results included.
  - No spawn was uncacheable. No misses, so no root causes to report.
  - Not done: the false-hit check against a third uncached build, and the second-user and second-machine variants.
- **O4** (two clean builds in different output bases): every first-party file under `bazel-out/*/bin/{app,feature,utility}` is identical:
  - B1: 2,867 files, and the `.ipa` (105 entries) is identical with signatures stripped;
  - B2: 1,292 files, `App.framework` included, identical even with signatures.
  - `*.runfiles_manifest` is excluded, because it maps to absolute output-base paths by design.
  - Only the output-base axis was toggled. The `TZ`/`LANG`, `--jobs`, strategy and time axes are not done.
- **E16:** in 10 of 10 repeats (B1 ×5, B3 ×5), revert then rebuild executed 0 spawns: all disk-cache hits, and 247/247 tests passed from cache.

### Re-validation after the review fix round (2026-11-28)
`/code-review` on `40216074` found 8 harness issues; they are fixed in the fix-round commit. The reported results were re-checked under the stricter rules:
- **Failed builds (issue 3):** none of the 164 measured records in `results.jsonl` has `exit != 0`. The report now drops such records and the runner fails the cell; nothing changed.
- **Re-run directories (issue 1):** the battery re-run of the B3 series had overwritten `B3-D/warm/clean` and `warm/N/r0`, so the old report took two launch intervals from the wrong build. The report now verifies each directory against its record (BEP wall time) and otherwise uses the BEP wall alone (`launch_unverified`). Effects:
  - **B3 warm clean: 158.1 s → 157.3 s;**
  - B3 N maximum: 4.18 → 4.17 s;
  - every other number is unchanged.

  New records store `wall_precise_s`, `launch_s`, their own `dir` and `timing_valid`, and every invocation gets a fresh directory.
- **O4 (issue 7):** with `identical` now also requiring equal file sets, B1 and B2 are still identical: `only_in_1`, `only_in_2` and per-bundle `only_in_one` are empty, and the bundle sets match.
- **Contamination exemptions (issue 8):** in the 137 valid timed builds only four kinds of process were booked as helpers. In total:
  - `com.apple.CoreSimulator.CoreSimulatorService` 19.6 s;
  - `ibtoold` 0.8 s;
  - `trustd` 0.2 s;
  - one iPhoneSimulator-platform helper, 0.0 s.

  No IDE tool (`clangd`, `sourcekit-lsp`) and no foreign `xcodebuild` appears. 17.6 of CoreSimulatorService's 19.6 s fall in the four fresh-server builds (B1 1.4, B2 1.4, B4 6.0, B3 8.8 s; ≤ 0.06 cores averaged over each build), and the other 133 builds share 2.0 s. That pattern fits Xcode toolchain and simulator-SDK probing by a new server, so it is judged a genuine build helper. CoreSimulatorService stays on the new, anchored allowlist (exact executable names under the Xcode and CoreSimulator directories, matched on the real executable path). No repeat was re-marked.

  The old records do not hold per-interval helper rates, so for the B3 and B4 warm clean builds it cannot be proven that the helper stayed under one core. New records store `helper_max_cores`. The pending C ×3 cells replace these single clean numbers anyway.

## Top 10 hotspots (ranked for the 16 GB goal and the dev loop)
1. **H1: codegen inputs include every transitive source, even under summaries** (U-0001).
   - Evidence: B1 E03 re-runs 108 codegen spawns with identical outputs (precision 0.05, 18.8 s against 6 s); E01 re-runs 10. In the upstream-pinned repro, a pure-Dart codegen action gets `core`'s summary (`9842d14…`, unchanged), and still re-runs because `core/lib/core.dart` is an input.
   - Cause: `dart_codegen.bzl:349-352` (`_transitive(cg.library_dep_srcs)`), with no `unused_inputs_list`.
   - Hypothesis: pruning sources that are covered by summaries makes body edits cut off at the summary, about −10 s on B1 E03.
2. **H2: one worker pool per builder shim** (U-0002).
   - Evidence: 7 shim binaries are 7 worker keys × the default 4 instances, so 21 to 26 resident `DartCodegen` workers at 290 to 790 MiB each, Σ 8.2 to 9.9 GiB. That is 60 % of the B1 clean tree peak of 13.6 GiB.
   - Hypothesis: one pool or a total cap gives Σ ≤ 2 GiB at a small wall-time cost. Arm T (`DartCodegen=1`) tests this: **PENDING (AC)**.
3. **H3: per-file symlink staging** (U-0003).
   - Evidence: `Symlink` is 97.6 % of created actions: 90,221 in B1, 709,739 in B4, for 69 packages.
     - B4/B3: each analysed target stages every external package file (`<t>.dart_analyze.extpkgs`, 2,244 links for one test target). 247 test targets × about 2,600.
     - B1: 51,698 links belong to the 21 Flutter-closure codegen targets.
   - Effect: a null build spends 3.2 to 3.8 s walking the graph; the server holds 1.4 to 4.0 GiB.
   - Hypothesis: one shared staging tree (or tree artifacts) per package closure makes the null build about 1 s and halves the server heap. This grows super-linearly with size.
4. **H4: Flutter-closure codegen runs without summaries.**
   - Evidence: 21 targets (go_router parts, wiring navigator shards). go_router takes 8.9 s per spawn with about 5,210 inputs. A wiring shard is the critical path of every B1 and B4 edit: 3.9 of 4.6 s in E01, 9.0 s in E03.
   - Cause: `dart_codegen.bzl:124-135` and `dart_analyzer_summary.bzl:120-137`.
   - Hypothesis: an embedder-aware SDK summary (X-10) cuts these to under 1 s.
5. **H5: same-package codegen fan-in.**
   - Evidence: a body edit in one bloc re-runs all 4 freezed actions and all 5 injectable shards of `trivia_quiz` (F-0028 §5), all of them "reads the edited file directly" through `_stage`.
   - Cause: partly our staging lanes (repo-side), partly that same-package sources are always inputs.
   - Hypothesis: per-file staging lanes in `buildgen` for shards, or H1's fix applied to the own package, bring B1 E01 to 4 s.
6. **H6: exec-config tools are built from source in every fresh output base.**
   - Evidence: `analyzer.kmod [for tool]` 9.4 to 11.9 s and the `analyzer_summary` kernel plus AOT snapshot (9.0 + 6.2 s) are on clean critical paths, and `DartCompile` totals 15 s per clean build.
   - Hypothesis: the disk cache already removes this (O1: 100 % hits); prebuilt tool snapshots would remove it for CI cold runs (X-21).
7. **H7: test critical path.**
   - Evidence: on B3 clean, one BDD target (`characters_search:bdd_test`) runs for 36 s, and the Flutter framework module `flutter.flutter.kmod` is compiled serially (26.5 s) before any Flutter test. `TestRunner` is 35 % of spawn time.
   - Hypothesis: shard large BDD targets, and cache or prebuild the framework module (X-16).
8. **H8: JIT warm-up of the codegen shims.**
   - Evidence: the first 3 incremental builds are 25 % slower (noise cell). The shims are kernel snapshots run by `dartvm`.
   - Hypothesis: AOT-compiled shims remove the warm-up and lower codegen CPU. This is also a measurement rule (three warm-up variants).
9. **H9: DartKernel multiplex workers.**
   - Evidence: a single process reaches 1.4 to 2.1 GiB (BEP); `kernel_worker` Σ 5.7 to 6.9 GiB in B3 and B4 clean. Plan §4.2: child ≤ 0.6 GiB, tree ≤ 2.5 GiB.
   - Hypothesis: X-08 sizing (children pool from a flag) trades little wall time.
10. **H10: whole-program FKC on every Dart edit.**
    - Evidence: B2 re-runs `FlutterKernelCompile` (7.2 s) even when its output is identical, as for every edit above.
    - At S0 this is well inside the 3 min target, but it scales with program size (X-04). The B2 edits should change code that survives AOT, so `gen_snapshot` is measured too.

Also found (not ranked): Bazel 9.3.0 `--batch` crashes after a successful build when multiplex workers are alive (`IllegalStateException: Shutdown in progress` in `WorkerMultiplexer.destroyProcess`, exit 37). It is a candidate issue for bazelbuild/bazel; no draft yet.

## Which experiment cards first (plan 04 §9.2)
1. **X-09 and X-08, flag only:** arm T already caps `DartCodegen` at 1 instance. Run B1 C T and B3 C T (**PENDING (AC)**), then sweep `--worker_max_instances=DartCodegen=1/2/4` with `--experimental_total_worker_memory_limit_mb`. This is the cheapest test of H2 and the largest K7 lever.
2. **A new card for H1 (U-0001)**, ahead of X-10: a fork patch that drops summarised sources from codegen inputs, with an ABBA A/B on B1, B3 E01 and E03 and O4 byte identity. Expected: B1 E03 18.8 s → about 8 s, and precision 0.05 → over 0.9.
3. **X-10 (H4):** an embedder-aware SDK summary, after H1, because H1 also covers Flutter closures for edits outside Flutter.
4. **X-13 (H3):** shared staging for the analyzer's external packages; measure the null build, the heap and the action count.
5. **X-21 (H6) and X-16 (H7):** cheaper, but they mostly affect clean and CI builds.

X-04 and X-02 (AOT) are not urgent at this size: AOT is 13 s of 68 s clean, and `gen_snapshot` peaks at 248 MiB.

## Candidate upstream issues
| ID | Repo | Issue | Draft |
|---|---|---|---|
| U-0001 | Mivr/ai_rules_dart | `dart_codegen` re-runs on body edits anywhere in its closure (sources are inputs next to their summaries; Flutter closures get no summaries) | [`documents/upstream/U-0001-…`](../upstream/U-0001-codegen-flutter-closure-reads-sources/) with a passing repro |
| U-0002 | Mivr/ai_rules_dart | one worker pool per builder shim: 21 to 26 resident codegen workers, Σ 8 to 10 GiB | [`documents/upstream/U-0002-…`](../upstream/U-0002-codegen-worker-pool-per-shim/) |
| U-0003 | Mivr/ai_rules_dart | per-target per-file staging of external packages (`.dart_analyze.extpkgs`, codegen `pkg_roots`): 710k Symlink actions at 69 packages | [`documents/upstream/U-0003-per-target-symlink-staging/`](../upstream/U-0003-per-target-symlink-staging/) |
| (not drafted) | bazelbuild/bazel | `--batch` exit 37 at shutdown with live multiplex workers | |
| (not drafted) | Mivr/ai_rules_dart | builder shims run as JIT kernel snapshots (H8) | |

## Implications / actions
- **TL:**
  - the cells marked PENDING (AC) need one more window, about 1.5 h;
  - K4's bounds need the corrections above before K4 can gate;
  - B2's body edits should survive AOT (pending-work candidate);
  - plan 04 §6.1 should require three warm-up variants for codegen-heavy series.
- **Repo-side, measure-first (KD-1), no change made here:** `--config=budget16` already caps the codegen pools; `.bazelrc` sets no `--worker_max_instances=DartCodegen` for arm D.
- **Tooling lessons:**
  - Use BEP `wallTimeInMs` plus `Launch Blaze` for wall time.
  - Do not use `--batch` on Bazel 9.3 with multiplex workers.
  - Check power before every build: a laptop can lose AC mid-window.


## TL correction, 2026-12-03 (from T-0084, F-0084)
H3 said the per-file symlink staging is why a null build takes 3.3 to 4.0 s. That is only partly right. The largest family, the analyzer's external-package staging (560,691 of B4's 700,436 `Symlink` actions), is declared but **never runs**: it costs analysis time and server heap, not the warm null build. The links that do run are the codegen `pkg_roots` (86,850 of the 110,919 actions a clean B4 executes). Patch `0004` (T-0084) removes the first family; ADR-0019 (T-0086) removes the second together with the codegen actions.
