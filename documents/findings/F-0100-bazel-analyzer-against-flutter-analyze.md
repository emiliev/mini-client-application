# F-0100: The Bazel analyzer against `flutter analyze`: the same check where both look; faster after leaf edits, slower after core edits and heavier in memory

- **Date:** 2026-12-12
- **Author:** crew: Engineer (T-0097); timed windows by the Tech Lead
- **Type:** Benchmark (timed by the TL; counts and memory by the engineer) and parity check
- **Related:** T-0097, F-0089 (lint on the old and new rules), F-0097 (test timings), T-0094 OPT 3, U-0013 (#238), U-0014 (#237), U-0015 (#283), U-0016 (#330): all four fixed on upstream `main` by 2026-12-13 (#241, #242, #291 and #295, #334), none released; upstream `main` read at `b0156a9c`; what waits for the release: [T-0098](../tasks/T-0098-rules-bump-and-second-profiling-round.md)

## Summary
- **The stock analyzer is neither slow nor memory-hungry here, once the `bazel-*` links are excluded.** `dart analyze` of the whole root takes 17.5 s and 2.0 GiB cold, about 9 to 10 s and 1.5 GiB warm, and **3.9 s and 0.55 GiB after any edit**. What made `flutter analyze` slow and heavy was the convenience links every checkout has: it analysed the output base (312,964 issues, 227 s and 9.4 GiB the first time, 80.5 s warm). The root excludes (`0c14fee0`) bring that to 5.1 s and under 1 GiB with the links present; the Bazel analyzer's findings are unchanged by them.
- **The Bazel analyzer is the same check on every file both analyse** (19 of 22 seeds agree, no other diagnostic differs). Its gaps were ours (files in no target, package-level options files) and are closed by T-0097 step 2; one is the rules' (U-0013, #238: a shared ruleset's excludes are not applied; fixed on upstream `main` on 2026-12-13 by #241, unreleased).
- **Without the summary fixes it was far slower than the stock analyzer, and it was faster before T-0094 OPT 3** (the state measured on 2026-12-12; the bullet on window 7 below gives today's). A clean lint is 438.8 s and 8.6 GiB; after a leaf body edit 60.4 s, after a core body edit 378.4 s. Before the test packages were split (window 6): 59.7 s clean, **0.8 s** after a leaf body edit, **1.8 s** after a core body edit: faster than `dart analyze`'s 3.9 s. Since the split, 268 of 717 analyses run over the sources of their whole closure (97 % of the analysis time): 7× slower clean, 67× and 196× after the two edits. The cause is in the rules (U-0014, #237); upstream fixed it on its `main` today (#242, unreleased).
- **Lint was half a full build** (`--config=lint` added its groups to `default`): 425.2 s and 5.3 GiB with the checks only (arm A). Step 2 names that `--config=analyze` (`tool/analyze.sh`); `--config=lint` keeps its meaning, the checks plus the full build, for CI gate 3, the TL gate and every other caller.
- **More analyzer workers make it worse:** with 14 per mnemonic instead of Bazel's 4, a clean lint takes 1,019 s, 11,899 CPU-s and 13.6 GiB. The same 717 analyses run (no work is duplicated); each one costs more.
- **With upstream's summary fixes backported (window 7, 2026-12-13) most of that is recovered:** a clean lint 77.6 s, a leaf body edit 0.9 s, a leaf API edit 2.0 s, a core body edit 15.7 s, a core API edit 36.2 s. 13 split libraries still analyse themselves from source (upstream #330; fixed on upstream `main` on 2026-12-13 by #334, unreleased and not backported).
- **Recommendation:** keep the Bazel lint build as the check of record (CI gate 3, the merge gate). `tool/analyze.sh` now answers faster than `flutter analyze` for leaf edits (0.9 to 2.0 s against 3.9 s) and slower for core edits (15.7 to 36.2 s) until the release with #334 (the fix of #330); `flutter analyze` itself is fast and small once the `bazel-*` links are excluded, so nobody needs to stop using it.

## Method
- **Timed (TL, 2026-12-12):** `tool/perf/run_matrix.py` from a dedicated worktree at `32e30da7`, private clones of `origin/main` (`1a553e6b`) unless stated, quiet machine, mains power, one Apple M4 Pro (14 cores). Windows 1a, 1b (clean, 3 runs; stock warm 5), 2 (warm server, 5 runs per edit), 3 (stock after the same edits, 5 runs), 5 (a developer's checkout, tree `2f5c6e5c`), 6 (`ab`, ABBA pairs, `1fa40102` against `2193b121`). Window 4 (arm T series) was not run. Medians; every build is a row of [`documents/evidence/T-0097/timed-records.tsv`](../evidence/T-0097/timed-records.tsv), summary [`timed-summary.md`](../evidence/T-0097/timed-summary.md).
- **Parity:** `tool/checks/T-0097-AC2_analyzer_parity.sh --ref 2f5c6e5c` (a private clone; `pub get --offline` at the root and in the three standalone tool packages; `fvm flutter analyze --no-pub` at the root against `tool/bazelw build --config=lint --keep_going //...` with no disk cache and `--symlink_prefix=/`), unseeded, then 22 seeds, then the root excludes on the seeded tree; a follow-up of five seeds (`documents/evidence/T-0097/parity-followup.py`).
- **Counts and memory (engineer):** `run_matrix.py … --counts-only --shared-machine` runs `T-0097-engineer-counts2` and `-counts3` on `2f5c6e5c` ([`counts2.md`](../evidence/T-0097/counts2.md), [`counts3.md`](../evidence/T-0097/counts3.md)). Spawn counts, re-run targets, process counts and memory from those; times only from the TL's windows.
- **Upstream:** `git log rules_dart-v0.44.0..b0156a9c` and its `ai-docs/performance/analysis-61k.md`, read-only.

## Question 4: is it the same check? (measured: `tool/checks/T-0097-AC2_analyzer_parity.sh` on `2f5c6e5c`, 2026-12-12)
Full table: [`documents/evidence/T-0097/parity.md`](../evidence/T-0097/parity.md) (22 seeds, the unseeded and seeded trees, the exit codes), and a follow-up of five seeds the main run could not settle ([`parity-followup.json`](../evidence/T-0097/parity-followup.json), script beside it).

**Answer: on every Dart file both of them analyse, yes. They agree on 19 of 22 seeds and on every diagnostic of both trees, except one Bazel-only case (the rules) and four ways the stock check sees more (ours, three of them; the fourth is noise).** The analyzer versions (the rules' pinned `package:analyzer` 14.5.0 against the SDK's in Dart 3.13.5) gave no differing diagnostic on any file both checked.

| Seed | Where | Stock | Bazel | |
|---|---|---|---|---|
| S01 error, S02 error demoted to warning by `errors:`, S03 warning, S04 lint + strict-inference | library | reported | reported | same |
| S09 deprecated member of another first-party package; S10 of the Flutter SDK | library | reported | reported | same |
| S11 lint, S12 error, S13 warning | test | reported | reported | same |
| S18 lint in a Bazel-built tool package (`tool/mc_arch_check`) | tool | reported | reported | same |
| S07 a lint under `// ignore:`; S19 a lint in an excluded fixture | | none | none | same |
| S05/F03 deprecated member of the same package | library | none | none | same: the analyzer no longer reports it by default (the expectation was wrong) |
| S06 unused import in a library that has an error; F01, F02 unused imports in a clean one | library | none; reported | none; reported | same: the analyzer drops `unused_import` in a library with errors |
| S15/F05 lint in a committed generated BDD test (`test/feature/*_test.dart`) | generated | none | none | same |
| **S14/F04 lint in a committed `*.g.dart`** | generated | none | **reported** | **Bazel only**: excludes that arrive through `include: package:mc_analysis/…` are not applied by the aspect (U-0013) |
| **S16 lint in a Dart file no target lists** | no target | reported | none | **stock only**: Bazel checks a target's own files |
| **S17 lint in `tool/gen`** (standalone package) | tool | reported | none | **stock only**: no Bazel target |
| **S20 `avoid_print` enabled by a package-level `analysis_options.yaml`** | options | reported | none | **stock only**: `//:analysis_config` lists only the root's options file |
| pubspec diagnostics (unseeded tree: 2 × `asset_does_not_exist`) | pubspec | reported | none | **stock only**: Bazel analyses `.dart` and options files |

**Exit codes** with one info-level lint in one package: `flutter analyze` 1 (`--no-fatal-infos`: 0); `dart analyze` 0 (`--fatal-infos`: 1); the Bazel lint build 1. Bazel behaves like `flutter analyze`'s default: any diagnostic, down to an info, fails. (The table in `parity.md` shows "nothing" for the two `dart analyze` rows: it read `dart analyze DIR`'s directory-relative paths as workspace paths; fixed in `363a15f0`, the logs `exit-2.log` and `exit-3.log` show the lint reported.)

### The four differences, what they mean here, and who closes them (all of ours closed in step 2: see "What is ours to do")
1. **Package-level options files are ignored by Bazel: confirmed (S20).** 19 options files besides the root's. 12 under `utility/` and `tool/l10n_check` only `include:` the shared ruleset and add nothing; `utility/mc_analysis`, `utility/mc_feature_flow` and `tool/mc_arch_check` add an exclude the root already has (`**/test/fixtures/**`) or one with no file under it (`build/**`); `utility/mc_analysis/lib/analysis_options.yaml` *is* the shared ruleset; `third_party/flow_builder` is `no-dart-analyze`; `tool/gen`, `tool/loc`, `tool/mcgen` have no Bazel target. **So today nothing is lost**, but a rule someone adds to a package's own file is enforced by the IDE and `flutter analyze` only. **Ours to close:** either list every options file in `//:analysis_config` (the rules support it: each file is judged by the nearest listed one) or delete the 12 redundant files and add a check that no new one appears outside the listed set.
2. **Files in no target are not checked by Bazel: confirmed (S16, and three live lints in `utility/mc_fixtures_*/tool/update_snapshots.dart`).** 266 tracked `.dart` files are in no target (a query against `git ls-files`): `tool/mcgen` 182 (analysed by CI gate 6), `tool/gen` 17 and `tool/loc` 4 (**analysed by no gate**), `app/mini_client/integration_test` 24 + `test_driver` 1 and `app/sandbox/universe_sandbox` 4 (the e2e journeys: **analysed by no gate**), 9 fixture scripts `utility/mc_fixtures_*/tool/*.dart` (**no gate**; 3 have a lint today), 2 deliberate spike fixtures, 23 evidence copies under `documents/`. **Ours to close:** a target (or `dart_analysis_test`) for the integration tests and the fixture scripts; `dart analyze` of `tool/gen` and `tool/loc` in gate 6 beside `tool/mcgen`; and a check that every tracked `.dart` file outside `documents/`, `tool/{gen,loc,mcgen}` and the spike fixtures is in some target.
3. **pubspecs are not analysed by Bazel: confirmed.** The only pubspec diagnostics today are two `asset_does_not_exist` for `assets/app_config.json`, a file Bazel generates (`//app/mini_client:BUILD.bazel`, git-ignored): noise by construction. What Bazel would miss is a pubspec mistake the analyzer catches (an asset path, an unknown key); CI gate 12 and the build itself cover the asset lists Bazel uses. **Accept**, nothing to close.
4. **The pinned analyzer (14.5.0) against the SDK's: not confirmed by any seed.** No diagnostic differed on any file both analysed (0 unexplained, 0 Bazel-only outside S14). The risk stays: a lint rule the rules' vendored linter knows and the SDK does not is accepted silently, and a new lint or a changed default lands at a different time in each. **Rules' matter, watch at each bump**: rerun the parity check after every rules or Flutter bump.

Plus one Bazel-only difference that is **the rules'** (U-0013): the shared ruleset's `exclude:` (generated code) is not applied by the aspect. No effect today (the generated files are lint-clean; CI gate 3 passes), but a generator change that emits a lint would fail the lint gate only.

### The root excludes (TL decision, `0c14fee0`)
`analysis_options.yaml` now excludes `bazel-*`, `bazel-*/**`, `documents/**` and (fix round) `**/build/**`: never source. Measured on the seeded tree (`parity.md`, last section):
- **Bazel:** the same 15 diagnostics before and after. **All 717 `DartAnalyze` actions run again once** (the root options file is an input of every one), no `DartAnalyzerSummary`.
- **Stock:** 131 diagnostics to 24 (the 107 evidence copies gone). On the unseeded tree the 114 become 7, all real: two in vendored `flow_builder` (deliberately unlinted, `no-dart-analyze` for Bazel), three lints in fixture scripts (difference 2), two pubspec warnings (difference 3).
- **Not excluded, on purpose:** `tool/mcgen`, `tool/gen`, `tool/loc`. They are real source with their own options. Their 4,754 issues in the first run came only from a missing `pub get` in those standalone packages; with `pub get` (as CI gate 6 does for `tool/mcgen`, and as the harness's `stock-setup` does for all three) they report 0 issues. A developer who runs `flutter analyze` at the root needs `pub get` there too.

## Question 1: one full check (timed; windows 1a, 1b, 2, 3)
| Check | Wall | CPU | Peak | Spawns |
|---|---|---|---|---|
| Bazel lint clean, arm D (fresh server, no disk cache) | 438.8 s (435.1 to 440.4) | 2,247 s | 8.62 GiB | 4,708 |
| Bazel lint clean, arm A (the checks only: `--output_groups=dart_analyze,dart_format`) | 425.2 s | 2,074 s | 5.25 GiB | 2,322 |
| Bazel lint clean, arm T (`budget16`) | 696.9 s | 1,887 s | 5.36 GiB | 4,708 |
| Bazel lint clean, arm W (14 analyzer workers per mnemonic) | 1,019.4 s | 11,899 s | 13.63 GiB | 4,708 |
| Bazel lint, null build, warm server | 0.6 s | 7 s | 5.81 GiB | 0 |
| Bazel lint, null build after a server restart | 7.1 s | 81 s | 1.47 GiB | 0 |
| `dart analyze` of the root, cold analyzer cache | 17.5 s | 28 s | 1.99 GiB | |
| `dart analyze`, warm cache | 10.1 s (7.2 to 13.6, falling run by run) | 16 s | 1.46 GiB | |
| `flutter analyze`, warm cache | 8.7 s (5.9 to 13.5, falling) | 12 s | 1.58 GiB | |

- **The stock analyzer checks the whole root 25× faster than a clean Bazel lint, in a quarter of its memory**, and leaves nothing resident. A warm Bazel server answers a null build in 0.6 s but holds 5.8 GiB to do it.
- **Arm A** (the checks without the kernels) saves half the spawns and 3.4 GiB of peak, but almost no time (425 s against 439 s): the analysis is the critical path, not the compile. Step 2 makes it the meaning of `--config=lint`.
- **Arm W is worse in every column.** The counts (run `counts2`, same tree) show the same 717 `DartAnalyze` and 348 `DartAnalyzerSummary` actions in arms D and W: no action is duplicated. What grows is the cost of each: the summed action time of `DartAnalyze` went from 4,414 s to 11,242 s and the analyzer processes' CPU from 1,993 s to 8,867 s (4.4×; the TL's timed CPU 5.3×), with 21 analyzer processes alive at once against 8. Each source-mode analysis stages and resolves up to 5,335 files (0.45 GiB per worker), so 28 of them on 14 cores contend for memory bandwidth and cores, and each takes longer. That the cost is contention, and not, for example, the Dart VM's parallel collector threads spinning across 28 processes, is a guess; the counts only exclude duplicated work.
- **Arm T** (`budget16`: 2 analyzer workers) trades 59 % more time for 38 % less peak.

## Question 2: after an edit (timed; windows 2 and 3, 5 runs each)
| Edit | Bazel lint, warm server | Spawns | Analyses re-run | `dart analyze`, warm cache |
|---|---|---|---|---|
| E30 one test file | **0.6 s** | 5 | 1 (`trivia_quiz:engine_test`) | 3.9 s |
| E13 BDD scenario (regenerated) | 4.7 s | 4 | 1 (`trivia_quiz:bdd_test`) | |
| E01 leaf body (`trivia_quiz` bloc) | 60.4 s (59.2 to 66.3) | 45 | 19: the library and 18 source-mode tests | 4.5 s |
| E02 leaf API | 63.8 s | 56 | 24 | 3.9 s |
| E07 freezed field (regenerated) | 60.8 s | 55 | 24 | |
| E31 one new lint (fails, as it must) | 55.3 s | 38 to 42 | 16 | 3.9 s (the lint reported: 115 issues) |
| E03 core body (`mc_prelude`) | **378.4 s** | 577 | 251: `mc_prelude` and all 250 source-mode targets | 3.9 s |
| E04 core API | 384.9 s | 1,041 | 465 | 3.9 s |

**Before T-0094 OPT 3 (window 6, ABBA, `1fa40102` against `2193b121`):**
| Cell | Before the split | After | Ratio | Spawns |
|---|---|---|---|---|
| clean | 59.7 s, 7.37 GiB | 424.3 s, 8.32 GiB | 7.1 | 4,344 / 4,696 |
| E01 leaf body | **0.8 s** | 54.3 s | 67 | 25 / 43 |
| E03 core body | **1.8 s** | 365.3 s | 196 | 339 / 569 |

- **Before the split, the Bazel analyzer was the faster check after a body edit** (0.8 s and 1.8 s against `dart analyze`'s 3.9 to 4.5 s): summaries cut the edit off at the edited package. After it, every test that reaches two targets of `mc_test_utils` or `mc_test_steps` is analysed from source, so any body edit in its closure re-analyses it in full.
- A test-file edit is still the Bazel analyzer's best case (0.6 s): only that test re-runs.
- `dart analyze` costs the same after any edit (3.9 s, 0.55 GiB), because it re-checks everything against its cache.

## Question 5: where the Bazel time goes (counts)
- **97 % of `DartAnalyze` action time is 268 of 717 actions**: every target whose closure reaches two targets of the split test packages (`mc_test_utils`, 12 targets; `mc_test_steps`, 45). They stage their whole closure (an app test: 5,335 `.dart` files, the Flutter framework and sky_engine among them, 3,037 of ours) and resolve it from source: 4,278 of 4,414 s of action time. The other 449 use summaries, about 0.3 s each. Reproduced on two libraries with the release archive; filed as #237 (U-0014); fixed on upstream `main` by #242 ("summarize a target that adds libraries to a split package"), unreleased.
- **The critical path** of a clean build is one app test's analysis, after building the rules' analyzer tool from source (`RULES_DART_TOOLS=source`, F-0093/U-0006).
- **Parallelism** is Bazel's default of 4 workers per mnemonic (8 analyzer processes in arm D): not a setting of ours, and raising it does not help (arm W).
- **Lint was half a full build:** 2,931 of 4,708 spawns compiled and linked kernels (`--config=lint` added to `default`); arm A shows the analysis alone (2,322 spawns).
- **Scaling:** F-0089's exponent of about 1.0 predates the split; with source-mode tests each new test re-reads its closure, so the clean lint grows faster than linearly while U-0014 stands.

## Question 3: memory (timed peaks; resident from the counts run)
| Run | Peak | What it is |
|---|---|---|
| Bazel lint clean, arm D / A / T / W | 8.62 / 5.25 / 5.36 / 13.63 GiB | arm D's largest Σ per class: analyzer workers 3.3, kernel workers 3.4, server 1.7 (counts run) |
| Bazel lint null, warm / after a restart | 5.81 / 1.47 GiB | the resident server and workers / a new server |
| Bazel lint after an edit (E01 to E31) | 4.7 to 6.7 GiB | |
| `dart analyze` cold / warm / after an edit | 1.99 / 1.46 / 0.55 GiB | one analysis-server process |
| `flutter analyze` warm, no links | 1.14 to 1.58 GiB | window 5 and window 1a |
| **`flutter analyze` with live `bazel-*` links** | **9.42 GiB** first run, 2.95 GiB warm | it analyses the output base: 312,964 issues, 227 s / 80.5 s |
| `flutter analyze` with the links and the root excludes | 0.95 GiB | 114 issues, 7.2 s first run, 5.1 s warm |

**What stays resident** after a clean lint (counts run): **6.0 GiB in 23 processes**: the server 1.1, 8 kernel workers 2.7 (up to 0.69 each), 8 analyzer workers 1.4 (0.13 to 0.23 each), 4 format workers 0.5, 2 link workers 0.2. After the edit series Bazel had shrunk the idle pools to 2.7 GiB in 11 processes. The stock analyzer exits and leaves nothing but its cache on disk; the IDE's analysis server (not replaceable by Bazel, not measured) is the one that stays.

## Question 6: what "replace" needs in practice (done in step 2)
- **One command:** `tool/analyze.sh` lints what the change since the merge base affects (as CI gate 3), `--all` for everything, `--stock` for `flutter analyze`; one line per diagnostic (`path:line:col  severity  rule  message`), a summary, exit 1 on any.
- **Exit status:** any diagnostic fails, as `flutter analyze` (fatal infos on by default).
- **What stays stock:** the IDE's analysis server; `dart analyze` for `tool/mcgen`, `tool/gen` and `tool/loc` (gate 6).

## Question 7: what upstream is changing (read from `main` at `b0156a9c`, 2026-12-12; not released)
24 `perf(analyze)` / `feat(analyze)` commits after `rules_dart-v0.44.0`, measured upstream on a generated 61k-file workspace whose biggest package has 20,000 files. Ours are small: 144 packages, none near 1,024 files. What each does, and whether it reaches a cost we have:

| Upstream change | What it does | Our cost it addresses | Applies to our package sizes |
|---|---|---|---|
| `269315ac` summaries only when requested (our #194) | the aspect's `default` group no longer builds summaries | the 285 summary spawns in `test //...` (T-0094) | yes; we already avoid it with the aspect under `--config=lint` only (OPT 1b) |
| `e637412c` byte store kept between worker requests (`--analysis-cache-mb`, 1,024 MB default) | a worker keeps parsed units, linked libraries and diagnostics across requests | every edit: each DartAnalyze / DartAnalyzerSummary starts from nothing | partly: a request hits only when it lands on the worker that holds the entries (4 workers per mnemonic by default) |
| `fe87e09a` summary replay | a body edit that keeps a package's API writes the recorded summary | E01, E03: the edited package's summary is rebuilt | yes, for every package |
| `f33b6b37`, `c4d9cca1`, `421ede6d`, `fe7f3f62`, `2177142c`, `dec51aaf`, `39da3749`, `d0e8693b` sessions (a package kept open between requests) | relink only what an edit reaches, reuse findings | an edit inside a big package | no: kept only for packages of 1,024 files or more (`8d71f5c6`, `--analysis-session-min-files`) |
| `278f189f` load before resolve | faster relink on a new context | API edits (E02, E04) | yes, small |
| `5549ba86` disk tier (`--analysis-cache-dir=/abs/dir`, opt-in) | the store on disk; a new worker starts from it | null after a restart, the first lint after `bazel shutdown`, and a cache shared by all 4 workers | yes |
| `1ce1a8f3`, `6f8758f2`, `6d44b7ce`, `29678ce9`, `ebc6fd9a`, `aa9f8e7c`, `3a94ad7b`, `ca71b4d5` fine-grained dependencies (`--analysis-fine-dependencies`, opt-in) | a library keeps its diagnostics while the declarations it uses do not change | E04 (a core API edit re-checks every dependent) | possibly; measured upstream only on big packages, where it costs about 20 % on a cold open |
| `6e49d21a` format skips files already found formatted | | `DartFormat` on every edit of a target | yes |

**To try at the next bump** (each a `.bazelrc` line, measured as an arm against the default):
`--worker_extra_flag=DartAnalyze=--analysis-cache-dir=<abs dir>` and the same for `DartAnalyzerSummary` (null after restart, E01-E04); `--worker_extra_flag=DartAnalyze=--analysis-fine-dependencies` (E04). Not the worker count (arm W, question 1).

## Step 3: the upstream summary fixes as queue patches (counts, not timed; 2026-12-13)
**What is in the pin.** Queue patches `ai_rules_dart/0001-0004` on `rules_dart-v0.44.0`, with `--@rules_dart//dart:analyzer_split_summaries=true` in `.bazelrc`:
- `0001` is #242: a target that adds libraries to a split package gets a summary when it depends on one sibling.
- `0002` is #291: a target that depends on two siblings, one inside the other (`{a}` and `{a,b}`), gets one too (our U-0015, filed as #283).
- `0003-0004` are #295: a target that depends on a diamond of siblings gets one too (upstream's #292).

All of these are on upstream `main` and in no release yet. Each patch is trimmed to the files the release archive ships, keeps upstream's message and author, and leaves at the next bump. #291 depends on no other unreleased commit. #295 is in the queue because without it the diamond case stays in source mode.

**What they cover (measured; counts-only run on HEAD `07669860`, `documents/evidence/T-0097/s3-counts5.md`, against `s3-counts4.md` with `0001` alone):**

| | `0001` only | `0001-0004` |
|---|---|---|
| Split library targets (`mc_test_utils`, `mc_test_steps`) with a summary | 51 of 65 | **65 of 65** |
| `DartAnalyze` actions in source mode, clean | 268 of 719 (96 % of 2,174 s action time) | **13 of 721** (45 % of 222 s action time) |
| Critical path, clean | 66.1 s | 34.4 s |
| Analyses re-run after E01, leaf body | 19 | **1** (the edited target) |
| E02, leaf API | 25 | 25 (the real dependents) |
| E03, core body (`mc_prelude`) | 251 | **12** (11 in source mode) |
| E04, core API | 467 | 469 (11 in source mode) |

Parity is unchanged: `documents/evidence/T-0097/parity-s3b.md` is identical to `parity-s3.md` beyond its header, with every seed found the same and 0 unexplained differences. In the seeds control, an error is still found in each of three places, with the flag on and against summaries:
- a split library;
- a dependent of four split libraries;
- a dependent of a diamond (`isolation_test`).

With the flag off, the dependent's seed still fails, in source mode. `session` (four siblings) is summarized only with the flag. These are rows 1 to 6 of `s3-seeds.md`. Upstream's own tests of the three fixes pass on the fork (16 of 16, `s3-fork-tests.md`).

**What they do not cover (measured; U-0016, a draft):** the 13 actions still in source mode are not dependents. They are split library targets analysing themselves while they depend on a sibling: `:session`, `:init_flow`, `:test_container`, `:golden`, the `mc_test_utils` barrel, the `mc_test_steps` barrel and 7 steps. Each stages about 1,600 Flutter and pub files, because `_own_keys_conflict` sends a target to source mode when a dependency's summary covers its own package. That is still so on upstream `main` at `e92518c8`, and `documents/upstream/U-0016-*/repro/run.sh` reproduces it there. These actions run after every edit in their closure:
- E03 (a body edit in `mc_prelude`) re-runs 12 analyses, and 11 of them are these, 99.9 % of the re-run action time;
- E04 re-runs 469, and 11 of them are these.

**Measured after this section was written:** see "Window 7" below. The counts suggest the clean build and E01 improve the most. E03 is still bounded by the chain of source-mode analyses `session` → `test_container` → `init_flow` (the clean critical path's longest action is `init_flow`'s, 13.9 s), so it likely stays above `dart analyze`'s 3.9 s until U-0016 is fixed.

### Window 7 (TL, timed, 2026-12-13): `0162f056` against the tree with patches 0001 to 0004 and the flag on (`99498774`)
Quiet machine, mains power, ABBA pairs, B4 arm D; no build discarded.

| Cell | Pairs | Without | With | Ratio | CPU without | CPU with | Peak without | Peak with | Spawns |
|---|---|---|---|---|---|---|---|---|---|
| clean | 2 | 433.6 s | 77.6 s | 0.18 | 2,228 s | 591 s | 8.5 GiB | 7.7 GiB | 4,719 / 4,739 |
| E01 leaf body | 4 | 60.2 s | **0.9 s** | 0.015 | 264 s | 9 s | 8.9 GiB | 6.6 GiB | 45 / 25 |
| E02 leaf API | 4 | 60.7 s | **2.0 s** | 0.03 | 267 s | 15 s | 8.9 GiB | 6.7 GiB | 57 / 57 |
| E03 core body (`mc_prelude`) | 4 | 374.3 s | 15.7 s | 0.042 | 1,773 s | 77 s | 8.2 GiB | 7.8 GiB | 577 / 332 |
| E04 core API | 4 | 385.5 s | 36.2 s | 0.094 | 1,857 s | 207 s | 9.0 GiB | 8.2 GiB | 1,043 / 1,043 |

- **Leaf edits are below `dart analyze`'s 3.9 s again** (0.9 s and 2.0 s), as before the split (0.8 s for the body edit).
- **Core edits are not:** 15.7 s and 36.2 s, against 1.8 s for the core body edit before the split. The 13 split libraries that still analyse themselves from source (U-0016, upstream #330) re-run after any edit in their closure.
- **A clean lint is 77.6 s**, against 59.7 s before the split and 433.6 s without the patches.
- **TL decision:** the four patches and the flag go to `main` until the next release replaces them.

## What is ours to do, what is upstream's (state on 2026-12-13, after step 3)
Evidence of the validation: `documents/evidence/T-0097/s2-*.md`.

| Gap | Whose | State after step 2 | Validated |
|---|---|---|---|
| `flutter analyze` reads the output base through the `bazel-*` links | ours | **closed**: the root options file excludes `bazel-*`, `bazel-*/**` and `documents/**` (`0c14fee0`) | Bazel's findings identical on the seeded tree (every `DartAnalyze` re-runs once); window 5: 227 s / 9.4 GiB → 7.2 s / 0.95 GiB with the links present |
| A lint build is half a full build | ours | **closed**: `--config=analyze` asks for `dart_analyze,dart_format` only (`tool/analyze.sh`); `--config=lint` keeps the checks plus everything `//...` builds for CI gate 3, the TL merge gate and every other caller (fix round) | `s2-lint-configs.md` (9 rows: no first-party kernel under `analyze`; seeds fail `analyze`, `lint` and `test --config=lint`; `test --config=lint` runs the tests; `tool/analyze.sh` finds a lint in an e2e journey); `s2-opt1.md`, `s2-t0081-gates.md` (gate 3 through `ci.sh`) pass |
| No developer command beside `flutter analyze` | ours | **closed**: `tool/analyze.sh` (`b1b22df1`) | stub tests (16); row 8 of the lint-config control; a real edit (`s2-stock-format-gate6-analyze.md`) |
| Files in no target are not analysed (266) | ours | **closed**: the 27 e2e journeys and 2 drivers are sources of a `manual` flutter_test checked by `dart_analysis_test` (app and sandbox); the 9 fixture scripts are sources of their package's contract test, their 3 lints fixed; 303 files allow-listed with reasons (standalone tool packages, evidence, fixtures, vendored code, 2 spike negative fixtures); CI gate 17 and a TL merge gate (`3fccc9b2`, `2580ecd6`, `be149121`) | the new targets build and the 11 tests pass; gate 17's first run: 5,223 files, 4,920 analysed, 303 allow-listed, 0 problems (`s2-gate17.md`) |
| `tool/gen` and `tool/loc` analysed by no gate | ours | **closed**: `dart analyze --fatal-infos` in CI gate 6 and the TL merge gates (`89270673`) | gate 6 passes |
| Package-level options files ignored by Bazel (19) | ours | **closed**: 13 deleted; the 7 left are the three standalone tool packages', the shared ruleset, vendored `flow_builder`'s (all exempt) and two whose only exclude the root covers; a check in gate 16 and the TL gates (`99c11eb4`) | `flutter analyze` before and after the deletions: identical (4 diagnostics each); the format gate passes and changes nothing |
| pubspecs not analysed | accepted | the only diagnostics are two `asset_does_not_exist` for a Bazel-generated asset | — |
| Lints in committed `*.g.dart` reported despite the shared ruleset's exclude | upstream | **filed** as #238 (U-0013); after our answer to their question, **fixed on upstream `main` by #241** (2026-12-13; the pinned `package:analyzer` read an included pattern relative to the file that declares it, `dart analyze` relative to the file that includes it), unreleased, a breaking change there: compare the excluded files at the bump | repro on the release archive |
| 268 analyses from source because of the split test packages (97 % of the time) | upstream | **filed** as #237 (U-0014); **fixed on upstream `main` by #242** (opt-in `//dart:analyzer_split_summaries`), unreleased; backport as a queue patch and window 7 in step 3. **Step 3:** #242, #291 (our #283, U-0015) and #295 as queue patches `0001-0004`: 268 → 13 source-mode analyses; the 13 left are U-0016, filed as #330 and **fixed on upstream `main` by #334** (2026-12-13), unreleased, not backported | window 6: 7× clean, 67× and 196× after body edits; step 3 counts (`s3-counts5.md`) |
| Analyzer version drift (pinned 14.5.0 against the SDK's) | upstream, watched | rerun `tool/checks/T-0097-AC2_analyzer_parity.sh` at every rules or Flutter bump | no difference today |
| Analysis parallelism | ours | **leave the default** (4 per mnemonic): arm W is 2.3× slower | windows 1a, 1b |

**Why deleting the 13 options files changes nothing for the stock analyzer and the IDE.** For a file in those packages the analyzer now takes the nearest options file, the root's: the same `include: package:mc_analysis/analysis_options.yaml`, plus the root's excludes (`bazel-*`, `documents/**`, `**/test/fixtures/**`: none of those packages has such a path) and the root's `formatter: trailing_commas: preserve`. The analyzer settings are identical. The formatter setting is new for the IDE and the format gate in those packages, but the Bazel format check already formats them with it (it reads only the root file) and passes, and the format gate passes without it: every file is a fixed point of both, so no file changes. Measured: `flutter analyze` before and after the deletions gives the same 4 diagnostics, and the format gate passes and changes nothing. `mc_feature_flow`'s extra `build/**` exclude covered only untracked `flutter build` output. F-0021 had already recommended no per-package files (`flutter pub get` rewrites a Flutter package's own file).

## Recommendation
- **The check of record stays the Bazel lint build** (CI gate 3, the merge gate's lint step: `--config=lint`). On every file a target lists it is the same check as `flutter analyze` (question 4), and step 2 made every tracked `.dart` file either such a file or an explained exception (gate 17).
- **The stock analyzer is not the problem it seemed.** Without the `bazel-*` links it checks the whole root in 9 to 17 s and 1.5 to 2 GiB, and in 3.9 s and 0.55 GiB after any edit. The memory and time the PO saw came from the links (227 s, 9.4 GiB); the root excludes remove that for everyone.
- **Developers can use `tool/analyze.sh` instead of `flutter analyze` for leaf work now, and should keep `flutter analyze` for edits in core libraries** (state after window 7, 2026-12-13). With upstream's three summary fixes as queue patches, a Bazel lint after a leaf body or leaf API edit takes 0.9 s and 2.0 s (`dart analyze`: 3.9 s); after a core body or core API edit it takes 15.7 s and 36.2 s. The remaining cost is upstream #330 (U-0016), fixed on upstream `main` by #334 and due with the next release. What keeps this true:
  1. **The summary fixes stay in our pin** (queue patches `ai_rules_dart/0001` to `0004` and the flag, until the release that contains #242, #291 and #295).
  2. **`tool/analyze.sh` is the command**: the checks only, over what the change affects, `flutter analyze`'s output shape and exit status.
  3. **The gaps stay closed:** gate 17 (every `.dart` file analysed or allow-listed; no `part` listed apart from its library), the options-file check (gate 16), gate 6 for the standalone tool packages, and the parity check rerun at every rules or Flutter bump.
- **Either way** the gates run the Bazel check; `tool/analyze.sh --stock` runs `flutter analyze` with the root excludes for a core edit.
- **Do not raise the analyzer worker count** (arm W: 2.3× slower, 5.3× the CPU, 1.6× the memory). `budget16` (arm T) remains the low-memory option at 59 % more time.
- **What stays stock regardless:** the IDE's analysis server (live diagnostics; Bazel cannot replace it), and `dart analyze` of the standalone tool packages (gate 6).

## What is left (2026-12-13, T-0097 closed)
Nothing more can be measured on the current pins that would change the recommendation. The open items wait for the upstream release and are part 2 of [T-0098](../tasks/T-0098-rules-bump-and-second-profiling-round.md):
- **Core edits on the released rules.** #334 should take E03 and E04 from 15.7 s and 36.2 s towards the 1.8 s a core body edit took before the split. If it does, `tool/analyze.sh` is the faster check for every edit and the advice to keep `flutter analyze` for core edits goes.
- **The developer's command with the summary fixes, time and memory.** Window 7 timed the full lint build (arm D: the checks plus every kernel). `tool/analyze.sh` and arm A (`--config=analyze`) were last timed before the backports (clean 425.2 s, 5.25 GiB). Their peak and resident memory after an edit, beside the stock analyzer's 0.55 GiB, is the number this finding does not have.
- **Memory stays Bazel's weak side whatever the release brings:** a warm server and its worker pools hold 2.7 to 6.0 GiB between builds; the stock analyzer exits. `budget16` trades that for 59 % more time.
- **E07, E13, E30, E31** (a freezed field, a BDD scenario, a test file, an edit that introduces a lint) were not repeated in window 7.
- **Upstream's opt-in flags** (`--analysis-cache-dir`, `--analysis-fine-dependencies`; question 7) as arms.
- **Parity again**, because two upstream fixes change what is reported: #241 (which files an included `exclude:` removes) and #336 (findings that need offsets across packages).
- **Not measured and not planned:** the IDE's analysis server.

