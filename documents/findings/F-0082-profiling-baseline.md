# F-0082: Bazel profiling campaign 1, a baseline of the current tree

- **Date:** 2026-11-28
- **Author:** crew: Engineer (T-0082)
- **Type:** Benchmark
- **Related:** T-0082, plan 04 (§3 to §6, §8, §9.2, §10, §11.2), plan 02 §6.3, T-0016, F-0008, F-0007, F-0028, ADR-0015

## Summary
_(filled after the perf window)_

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
_(filled after the perf window)_
