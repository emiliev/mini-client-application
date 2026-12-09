# F-0089: Clean builds after committing generated code (campaign 2, first result)

- **Date:** 2026-12-03
- **Author:** Tech Lead (measured directly with the T-0082 harness; no crew)
- **Type:** Benchmark
- **Related:** ADR-0019, T-0086, F-0082 (campaign 1, the "before"), F-0086, P-133, T-0089; run summaries `documents/perf/runs/20261128T1642-S0-N-d510bc9.md` (before) and `documents/perf/runs/20261203T1200-S0-N-6de62ee.md` (after)

## Summary
Removing every code generator from the Bazel build (T-0086) made clean builds 26 to 75 % faster and cut their peak memory by about half to five sixths. A warm null build went from 3.3 to 4.0 s down to 0.2 s. The dev-loop memory target (6 GiB) is now met by the app build. The whole-repo target (8 GiB) is still missed on the default flags (10.7 to 10.9 GiB) and met with `--config=budget16` on the test build (5.1 GiB). The largest remaining consumer is the `DartKernel` worker pool.

## Method
- Same machine, harness and protocol as campaign 1 (F-0082 §Method): Apple M4 Pro, 14 cores, 48 GB; a fresh output base and a fresh server per repeat; warm repository cache; no disk cache; AC power; an exclusive window (no other Bazel server, no Simulator; load below 2 before each build).
- Tree: `origin/main` at `6de62ee4`: T-0086 merged, queue patch `0004` in place, the same 11 features. The rules pins are unchanged (v0.28.3 and v0.30.2).
- Three repeats per cell. None was contaminated.
- "Before" is campaign 1's run on `d510bc95`. It has three repeats for B1 (run `20261202T2330-S0-N-af8a78b`) and one fresh-server build for B2, B3 and B4.
- Two things differ between the trees besides codegen: patch `0004` (analyzer staging), and the committed generated files being ordinary sources. The effect measured here is "the tree as it is now" against campaign 1, not codegen alone.

## Results
| Build | Arm | Wall, before | Wall, after (median, min to max) | Change | Peak Σfootprint, before | After | Spawns, before → after | CPU s, before → after |
|---|---|---|---|---|---|---|---|---|
| B1 sim app | D | 74.1 s (n = 3) | **43.9 s** (42.1 to 44.0) | −41 % | 13.9 GiB | **4.1 GiB** | 755 → 453 | about 770 → 349 |
| B1 sim app | T (`budget16`) | not measured | 46.3 s (43.9 to 46.4) | | not measured | 3.0 GiB | 453 | 324 |
| B2 device `App.framework` | D | 68.4 s (n = 1) | **17.4 s** (17.4 to 17.5) | −75 % | 12.7 GiB | **2.1 GiB** | → 170 | 514 → 51 |
| B3 host tests | D | 157.3 s (n = 1) | **116.4 s** (109.0 to 116.6) | −26 % | 21.2 GiB | **10.9 GiB** | → 2,416 | 1,256 → 908 |
| B3 host tests | T | not measured | 130.5 s (128.6 to 144.9) | | not measured | **5.1 GiB** | 2,416 | 670 |
| B4 lint | D | 94.4 s (n = 1) | **61.5 s** (60.2 to 63.7) | −35 % | 22.2 GiB | **10.7 GiB** | → 2,401 | 945 → 520 |
| B1 null build, warm | D | 3.35 s, 0 spawns | **0.20 s** bare, 0.17 s instrumented, 0 spawns | −94 % | 13.5 GiB resident | 4.0 GiB resident | 0 | |

Instrumentation (profile, BEP, exec log) adds nothing measurable to a null build: 0.17 s against 0.20 s.

### Where the memory is now (Σ per class at its own peak, MiB)
| Cell | kernel_worker | bazel-server | analyzer | flutter_tester | native | dart_other |
|---|---|---|---|---|---|---|
| B1 D | 3,484 | 795 | | | 1,662 | 619 |
| B1 T | 2,325 | 797 | | | 1,592 | 564 |
| B2 D | 801 | 623 | | | | 530 (plus `frontend_server` 823) |
| B3 D | 5,643 | 1,878 | 1,637 | 1,849 | | 2,029 |
| B3 T | 1,973 | 1,263 | 1,348 | 1,051 | | 1,577 |
| B4 D | 6,156 | 1,982 | 2,156 | | | 1,694 |

The codegen class is gone: it was 8.2 to 9.9 GiB in campaign 1. `kernel_worker` (the `DartKernel` multiplex workers, F-0082 H9) is now more than half of every whole-repo peak.

### Critical paths
- **B1** (35 s of 44 s): one `DartKernel` module compile of a pub package closure, 23 s.
- **B2:** the whole-program `FlutterKernelCompile`, 7.3 s of 14.9 s.
- **B3:** `characters_search:bdd_test`, 38.8 s of 77 s. `TestRunner` is 418 s of spawn time, `DartKernel` 248 s.
- **B4:** a kernel module compile, 25.8 s of 42 s.

## What the caps cost
`--config=budget16` halves the test build's peak (10.9 → 5.1 GiB) for 12 % more wall time (116 → 131 s) and less CPU. On the app build it saves 1.1 GiB for 2.4 s. The config still names the codegen mnemonics, which are now dead; plan 04 §7.2 should drop them.

## Against plan 04's targets (S2 targets; this tree is about S0)
| KPI | Now | Target | |
|---|---|---|---|
| K2.1 null build, warm | 0.2 s | ≤ 1 s | **met** (was the largest miss) |
| K7 dev loop | B1 clean 4.1 GiB (arm D), 3.0 GiB (arm T) | ≤ 6 GiB | **met** for clean; edits not measured yet |
| K7 whole repo | 10.7 to 10.9 GiB (arm D); 5.1 GiB (B3, arm T) | ≤ 8 GiB | missed on arm D, met on arm T for B3; B4 on arm T not measured |
| K1 clean times | 17 to 116 s | 8 to 12 min | met, on a tree a fifth of the target size |

## Not measured yet (T-0089)
- Incremental edits. The edit corpus needs a regeneration step for edits to generator inputs (a freezed field, an ARB string, a `.feature`), and the expected rebuilt sets were written for the codegen tree.
- B4 on arm T; B2 and B4 null builds; null builds after a restart.
- The app's memory while it runs, and a build while the Simulator and the app are running.
- The cost that moved out of the build: `tool/gen.sh --all` takes about 86 s by the T-0086 engineer's measurement, and `--check --all` took 209 to 336 s in the TL's merge gates on a shared machine. Neither is a timed measurement.

## Implications
- The 16 GB goal now depends on the `DartKernel` worker pool (X-08), not on codegen. The first experiment is a cap sweep on `--worker_max_multiplex_instances=DartKernel`, with a view to making part of `budget16` the default.
- The first critical-path lever for B1 and B4 is the single 23 to 26 s pub-closure kernel module compile.
- Campaign 1's incremental findings H1, H4 and H5 no longer apply to this tree; they remain upstream material (U-0001).
- If the rules migration goes ahead (plan 06), these numbers are the "before" for its M0 step: the new rules change the kernel compiler, so every figure here will move.


## Growth point 1: after generation wave 1 (2026-12-03)
The same cells on `origin/main` at `0b96f075`, after T-0087 wave 1 added 9 generated feature modules (run `20261203T1435-S0-N-0b96f07`, summary `documents/perf/runs/20261203T1435-S0-N-0b96f07.md`). Three repeats per cell, AC power, an exclusive window, none contaminated.

| | 71 packages, 11 features | 80 packages, 20 features | Change |
|---|---|---|---|
| Tests in `//...` | 249 | 280 | +12 % |
| `source` hand + scaffold LOC | 41,931 | 47,580 | +13 % |
| Committed generated LOC | about 36,100 | about 47,500 | +32 % |

| Build | Wall, before → after | Peak Σfootprint | Spawns | CPU s |
|---|---|---|---|---|
| B1 sim app, arm D | 43.9 → 45.2 s (+3 %) | 4.1 → 4.0 GiB | 453 → 480 | 349 → 355 |
| B1 null build, warm | 0.20 → 0.22 s | 4.0 → 3.9 GiB | 0 | |
| B2 device `App.framework` | 17.4 → 18.5 s (+6 %) | 2.1 → 2.2 GiB | 170 → 188 | 51 → 53 |
| B3 host tests, arm D | 116.4 → 117.0 s (+1 %) | 10.9 → 10.9 GiB | 2,416 → 2,698 | 908 → 989 |
| B3 host tests, arm T | 130.5 → 138.8 s (+6 %) | 5.1 → 4.9 GiB | 2,416 → 2,698 | 670 → 822 |
| B4 lint, arm D | 61.5 → 71.2 s (**+16 %**) | 10.7 → 10.3 GiB | 2,401 → 2,674 | 520 → 631 |

Reading it, with one caution: two sizes cannot fit an exponent (K10 needs at least three).
- **Memory is flat.** Peaks are set by the worker pools and the largest single compile, not by the number of packages, at this size.
- **App builds grow slowly:** +3 % and +6 % wall time for 13 % more source. Their critical path is still one pub-closure kernel module (B1) and the whole-program kernel compile (B2).
- **Lint grows fastest:** +16 % wall time and +21 % CPU for 11 % more spawns. Analysis work per target is the suspect (F-0084, P-134 c: it grows with targets × closure size). Watch this cell in the next waves.
- **The test build's wall time is flat** on arm D because its critical path is one long BDD target (39 s); CPU grows 9 %. On arm T, with capped workers, the extra work shows as +6 % wall time.
- The null build stays at 0.2 s.


## Growth point 2: after generation wave 2, and the first exponents (2026-12-03)
The same cells on `origin/main` at `b97f93fe`, after T-0087 wave 2 added 20 more generated modules (run `20261203T1730-S0-N-b97f93f`, summary `documents/perf/runs/20261203T1730-S0-N-b97f93f.md`). Three repeats per cell, AC power, an exclusive window, none contaminated.

| | Point 0 | Point 1 | Point 2 |
|---|---|---|---|
| Packages | 71 | 80 | 100 |
| Features | 11 | 20 | 40 |
| Tests in `//...` | 249 | 280 | 352 |
| `source` hand + scaffold LOC | 41,931 | 47,580 | 65,536 |
| Committed generated LOC | about 36,100 | about 47,500 | about 72,300 |

| Build | Wall s (median) | Peak Σfootprint GiB | Spawns | CPU s | Exponent, wall against packages (R²) | Exponent, CPU against packages (R²) |
|---|---|---|---|---|---|---|
| B1 sim app, arm D | 43.9 / 45.2 / 50.8 | 4.1 / 4.0 / 4.0 | 453 / 480 / 540 | 349 / 355 / 382 | **0.44** (0.98) | 0.28 (0.96) |
| B2 device `App.framework` | 17.4 / 18.5 / 19.8 | 2.1 / 2.2 / 2.3 | 170 / 188 / 228 | 51 / 53 / 58 | **0.36** (0.99) | 0.38 (1.00) |
| B3 host tests, arm D | 116.4 / 117.0 / 143.9 | 10.9 / 10.9 / 10.9 | 2,416 / 2,698 / 3,314 | 908 / 989 / 1,229 | **0.66** (0.90) | 0.90 (0.99) |
| B3 host tests, arm T | 130.5 / 138.8 / 182.9 | 5.1 / 4.9 / 5.0 | same | 670 / 822 / 982 | **1.02** (0.97) | 1.08 (0.96) |
| B4 lint, arm D | 61.5 / 71.2 / 90.2 | 10.7 / 10.3 / 10.4 | 2,401 / 2,674 / 3,258 | 520 / 631 / 786 | **1.11** (1.00) | 1.18 (0.98) |
| B1 null build, warm | 0.20 / 0.22 / 0.27 | | 0 | | | |

Exponents are log-log least-squares fits over three points, with a 1.4× range in package count. They are a first reading, not a result: plan 04's K10 wants S0 to S4, and its ceiling is 1.3 for any metric (1.10 for clean CPU).

What the three points say:
- **Memory does not grow with package count at this size.** Every peak is within noise of its first value. The peaks are set by worker-pool sizes and the largest single compile.
- **App builds grow well below linearly** (0.36 to 0.44). Most of their time is fixed cost: the pub-closure kernel module, the Flutter framework and the native glue. Added features are a small share.
- **Lint grows slightly faster than linearly** (wall 1.11, CPU 1.18). It is the only cell near plan 04's CPU ceiling of 1.10, and above it. Each analysed target pays for its closure (F-0084, P-134 c).
- **The test build grows about linearly in CPU** (0.90 on arm D, 1.08 on arm T). On arm D the wall time lags (0.66) because 14 cores absorb the extra test targets until the long BDD target stops being the critical path. With capped workers (arm T) the wall time follows the CPU.
- **The cap's cost grows with size:** `budget16` cost 12 % of the test build's wall time at 71 packages and 27 % at 100.
- The null build creeps from 0.20 to 0.27 s. That is still far under the 1 s target, but it is worth a look at 150 packages or more.

**Projection, to be checked rather than trusted:** at the catalogue's 169 packages these exponents give about 64 s for the sim app, about 24 s for the device framework, about 160 s for lint and about 200 s (arm D) to 310 s (arm T) for the test build, with memory unchanged. All of that is inside plan 04's S2 time targets. The whole-repo memory target (8 GiB) still needs the kernel-worker caps.


## Growth point 3: after generation wave 3 (2026-12-03)
The same cells on `origin/main` at `be61d104`: 114 packages, 54 features, 403 tests (run `20261203T2015-S0-N-be61d10`, summary `documents/perf/runs/20261203T2015-S0-N-be61d10.md`). Three repeats per cell, AC power, an exclusive window, none contaminated. `source` hand + scaffold LOC is 63,936 with generated fixtures in their own class (the 65,536 quoted for point 2 used the old classing; the comparable figure there is 54,372).

| Build | Wall s at 71 / 80 / 100 / 114 packages | Peak Σfootprint GiB | Spawns | CPU s | Wall exponent (R²) | CPU exponent (R²) | Projected wall at 169 |
|---|---|---|---|---|---|---|---|
| B1 sim app, arm D | 43.9 / 45.2 / 50.8 / 55.0 | 4.1 / 4.0 / 4.0 / 4.1 | 453 / 480 / 540 / 582 | 349 / 355 / 382 / 403 | 0.48 (0.98) | 0.31 (0.98) | 66 s |
| B2 device `App.framework` | 17.4 / 18.5 / 19.8 / 21.1 | 2.1 / 2.2 / 2.3 / 2.3 | 170 / 188 / 228 / 256 | 51 / 53 / 58 / 63 | 0.39 (0.99) | 0.43 (0.99) | 25 s |
| B3 host tests, arm D | 116.4 / 117.0 / 143.9 / 145.1 | 10.9 / 10.9 / 10.9 / 10.6 | 2,416 / 2,698 / 3,314 / 3,754 | 908 / 989 / 1,229 / 1,364 | 0.55 (0.91) | 0.88 (1.00) | 184 s |
| B3 host tests, arm T | 130.5 / 138.8 / 182.9 / 198.7 | 5.1 / 4.9 / 5.0 / 5.2 | same | 670 / 822 / 982 / 1,115 | 0.95 (0.98) | 1.02 (0.98) | 293 s |
| B4 lint, arm D | 61.5 / 71.2 / 90.2 / 98.6 | 10.7 / 10.3 / 10.4 / 10.7 | 2,401 / 2,674 / 3,258 / 3,674 | 520 / 631 / 786 / 854 | 1.01 (0.99) | 1.03 (0.97) | 150 s |
| B1 null build, warm | 0.20 / 0.22 / 0.27 / 0.28 | | 0 | | | | |

With four sizes over a 1.6× range in package count:
- **Memory is still flat.** Four sizes, no trend.
- **Lint's exponent came down to 1.01** (CPU 1.03) from 1.11 at three points. The step from 100 to 114 packages was cheaper than the earlier ones: wave 3's modules are mostly list modules, which have smaller closures than the search and wizard modules of wave 2. Lint grows with what is added, not just how much. It is linear, and inside plan 04's 1.10 CPU ceiling on this evidence.
- **App builds:** 0.39 to 0.48. Stable.
- **Tests:** CPU 0.88 (arm D) and 1.02 (arm T); wall 0.55 and 0.95. On arm D the wall time moves in steps, because the 14 cores absorb added test targets until the pool is full.
- The cap's cost on the test build is now 37 % (145 → 199 s) for half the memory.
- No metric is near plan 04's 1.3 ceiling. The caveat stands: the range is narrow, and every added module is a generated one of five shapes, so the tree is growing more uniformly than a hand-built one would.


## Growth point 4 (partial): after generation wave 4 (2026-12-03)
`origin/main` at `38b05dd1`: 124 packages, 64 features, 429 tests (run `20261203T2305-S0-N-38b05dd`). The window was cut short: the Mac was unplugged at 23:16 and restarted shortly after. Only the cells that finished on AC power count; the one B2 repeat that ran on battery was marked contaminated by the runner and is not used.

| Build | Wall s at 71 / 80 / 100 / 114 / **124** packages | Peak Σfootprint GiB | Spawns | CPU s |
|---|---|---|---|---|
| B1 sim app, arm D | 43.9 / 45.2 / 50.8 / 55.0 / **58.4** (57.6 to 60.0, n = 3) | 4.1 / 4.0 / 4.0 / 4.1 / 4.1 | 453 / 480 / 540 / 582 / 612 | 349 / 355 / 382 / 403 / 442 |
| B1 null build, warm | 0.20 / 0.22 / 0.27 / 0.28 / **0.30** | | 0 | |

- The app build's wall-time exponent over five sizes is about 0.5, as before. Memory is still flat.
- **Not measured at 124 packages:** B2, B3 (both arms) and B4. They are pending an AC window; the next full point will be taken after wave 5 instead of repeating this size.


## Old rules against new rules, same tree, interleaved (2026-12-04/05)
The first controlled comparison: `OLD` = `f676eb0b` (`ai_rules_dart` v0.28.3, `ai_rules_flutter` v0.30.2) against `NEW` = `f35ec4eb` (`rules_dart-v0.38.0`, `rules_flutter-v0.42.0`), both the 144-package, 84-feature tree with committed generated code. Run `20261204T2315-ab-clean1`: ABBA order, 2 pairs per cell, each build from a private clone with the built commit recorded, a fresh output base and server per build, no disk cache, AC power, an exclusive window, nothing contaminated.

| Clean build | Wall s, old → new | Ratio | Peak Σfootprint GiB, old → new | CPU s, old → new | Spawns, old → new |
|---|---|---|---|---|---|
| B1 sim app, arm D | 64.0, 62.8 → 35.6, 36.2 | **0.57** | 3.9 → 2.9, 2.6 | 466, 444 → 308, 292 | 672 → 516 |
| B1 sim app, arm T | 76.3, 77.0 → 38.1, 38.7 | **0.50** | 2.8 → 2.3, 2.7 | 397, 408 → 297, 301 | 672 → 516 |
| B2 device `App.framework`, arm D | 24.3, 23.5 → 24.3, 23.6 | 1.00 | 2.4, 2.5 → 1.8, 1.7 | 70 → 63, 65 | 316 → 154 |
| B4 lint, arm D | 126.3, 128.7 → 68.0, 67.3 | **0.53** | 11.8, 10.1 → 7.5, 7.4 | 1,098, 1,087 → 588, 582 | 4,476 → 4,299 |
| B4 lint, arm T | 138.4, 138.0 → 77.7, 74.6 | **0.55** | 5.2, 5.1 → 4.6, 4.4 | 746, 722 → 502, 513 | 4,476 → 4,299 |

- The new rules roughly halve the clean time of the debug app build and of lint, with a third less peak memory. The device (AOT) build's time is unchanged; its peak is lower.
- Arm T is `--config=budget16` as each tree ships it, and the caps differ between the trees (T-0089 step 0), so the arm T rows compare "the capped configuration each tree ships".
- **Not measured:** the test build (B3). Its window (`ab-clean2`) was cut off by the 2-hour limit of a background job: the first window took 115 minutes where 50 were estimated, because every clean build pays the cool-down and the wait for a quiet machine. The edit, null-build, run-time and dev-session cells did not run either.
- The PO redirected the work on 2026-12-09 to **the rules update and then test speed only** (T-0093, T-0094). The B3 comparison is taken up there, against the newest rules.
