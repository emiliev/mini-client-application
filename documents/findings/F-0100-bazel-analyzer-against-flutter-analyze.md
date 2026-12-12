# F-0100: The Bazel analyzer against `flutter analyze`: the same check where both look, and where the time and memory go

- **Date:** 2026-12-12
- **Author:** crew: Engineer (T-0097)
- **Type:** Benchmark (counts and memory; the timed cells are the TL's) and parity check
- **Related:** T-0097, F-0089 (lint on the old and new rules), F-0097 (test timings), T-0094 OPT 3, U-0013, U-0014, upstream `main` at `b0156a9c`

## Summary
- **It is the same check on every file both analyse.** 19 of 22 seeds agree; on the whole tree no diagnostic differs on a file both checked. Bazel fails on any diagnostic down to an info, like `flutter analyze`'s default. **Four gaps:** Bazel ignores package-level options files (nothing lost today), files in no target (266 tracked files, 29 of them the e2e journeys and drivers and 9 fixture scripts that no gate analysed), pubspecs (only noise today), and it reports lints in committed `*.g.dart` that the shared ruleset excludes (the rules: U-0013).
- **What made `flutter analyze` slow and heavy here was the `bazel-*` links.** In a checkout that has them (every developer checkout and fleet worktree), `flutter analyze` analysed the output base: 312,964 issues, 10.1 GiB peak, 305 s, against 114 issues, 1.6 GiB, 12 s without them (loaded machine, indicative). The root excludes (`0c14fee0`, TL decision) bring it back to 114 issues and 1.7 GiB with the links present; the Bazel analyzer's findings are unchanged by them, and every `DartAnalyze` runs once more.
- **97 % of the Bazel analyzer's time is 268 of 717 targets analysed from source.** Every target that reaches two targets of the split test packages (`mc_test_utils`, `mc_test_steps`, T-0094 OPT 3) is analysed over its whole closure (up to 5,335 files) instead of against summaries, so a body edit in `mc_prelude` re-analyses 250 tests. A rules matter, reproduced on two libraries: U-0014.
- **A lint build is half a full build:** `--config=lint` adds its groups to `default`, so 2,931 of its 4,696 spawns compile and link kernels. Asking for the checks only (arm A) leaves 2,318 spawns and a 5.3 GiB peak instead of 7.8.
- **Parallelism is Bazel's default of 4 workers per mnemonic**, not a setting of ours (8 analyzer processes in arm D, 21 with 14 allowed); lifting it costs 6 GiB of peak memory while U-0014 stands.
- **Memory:** a clean lint peaks at 7.8 GiB and leaves 6.0 GiB resident (server 1.1, 8 kernel workers 2.7, 8 analyzer workers 1.4); the stock analyzer peaks at 1.6 to 2.0 GiB and leaves nothing.
- **Recommendation:** the Bazel lint build stays the check of record; it replaces `flutter analyze` for developers once the gaps of question 4 are closed (ours), with a lint-only command; it becomes the *faster* check after an edit only with U-0014 fixed upstream.

## Method
- Parity: `tool/checks/T-0097-AC2_analyzer_parity.sh --ref 2f5c6e5c` (a private clone; `pub get --offline` at the root and in the three standalone tool packages; `fvm flutter analyze --no-pub` at the root against `tool/bazelw build --config=lint --keep_going //...` with no disk cache and `--symlink_prefix=/`), unseeded, then 22 seeds, then the root excludes on the seeded tree; a follow-up of five seeds in packages with no error seed (`documents/evidence/T-0097/parity-followup.py`).
- Counts and memory: `run_matrix.py run --run-id T-0097-engineer-counts2 --tree 2f5c6e5c --counts-only --shared-machine --repeats 1 --n-null 2 --n-nr 1 --clean-repeats 1 --cells series:B4 clean:B4:W stock:SD:clean stock:SD:warm stock:SF:warm stock:SF:warm:links+excluded stockseries:SD`; `clean:B4:A` in `T-0097-engineer-counts3`. The machine was shared with T-0096's loaded reproductions (load 20 to 130): **no wall-clock or CPU figure here is a result**; spawn counts, re-run targets, process counts and memory are.
- Upstream: `git log rules_dart-v0.44.0..b0156a9c` and its `ai-docs/performance/analysis-61k.md`, read-only.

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

### The four differences, what they mean here, and who closes them
1. **Package-level options files are ignored by Bazel: confirmed (S20).** 19 options files besides the root's. 12 under `utility/` and `tool/l10n_check` only `include:` the shared ruleset and add nothing; `utility/mc_analysis`, `utility/mc_feature_flow` and `tool/mc_arch_check` add an exclude the root already has (`**/test/fixtures/**`) or one with no file under it (`build/**`); `utility/mc_analysis/lib/analysis_options.yaml` *is* the shared ruleset; `third_party/flow_builder` is `no-dart-analyze`; `tool/gen`, `tool/loc`, `tool/mcgen` have no Bazel target. **So today nothing is lost**, but a rule someone adds to a package's own file is enforced by the IDE and `flutter analyze` only. **Ours to close:** either list every options file in `//:analysis_config` (the rules support it: each file is judged by the nearest listed one) or delete the 12 redundant files and add a check that no new one appears outside the listed set.
2. **Files in no target are not checked by Bazel: confirmed (S16, and three live lints in `utility/mc_fixtures_*/tool/update_snapshots.dart`).** 266 tracked `.dart` files are in no target (a query against `git ls-files`): `tool/mcgen` 182 (analysed by CI gate 6), `tool/gen` 17 and `tool/loc` 4 (**analysed by no gate**), `app/mini_client/integration_test` 24 + `test_driver` 1 and `app/sandbox/universe_sandbox` 4 (the e2e journeys: **analysed by no gate**), 9 fixture scripts `utility/mc_fixtures_*/tool/*.dart` (**no gate**; 3 have a lint today), 2 deliberate spike fixtures, 23 evidence copies under `documents/`. **Ours to close:** a target (or `dart_analysis_test`) for the integration tests and the fixture scripts; `dart analyze` of `tool/gen` and `tool/loc` in gate 6 beside `tool/mcgen`; and a check that every tracked `.dart` file outside `documents/`, `tool/{gen,loc,mcgen}` and the spike fixtures is in some target.
3. **pubspecs are not analysed by Bazel: confirmed.** The only pubspec diagnostics today are two `asset_does_not_exist` for `assets/app_config.json`, a file Bazel generates (`//app/mini_client:BUILD.bazel`, git-ignored): noise by construction. What Bazel would miss is a pubspec mistake the analyzer catches (an asset path, an unknown key); CI gate 12 and the build itself cover the asset lists Bazel uses. **Accept**, nothing to close.
4. **The pinned analyzer (14.5.0) against the SDK's: not confirmed by any seed.** No diagnostic differed on any file both analysed (0 unexplained, 0 Bazel-only outside S14). The risk stays: a lint rule the rules' vendored linter knows and the SDK does not is accepted silently, and a new lint or a changed default lands at a different time in each. **Rules' matter, watch at each bump**: rerun the parity check after every rules or Flutter bump.

Plus one Bazel-only difference that is **the rules'** (U-0013): the shared ruleset's `exclude:` (generated code) is not applied by the aspect. No effect today (the generated files are lint-clean; CI gate 3 passes), but a generator change that emits a lint would fail the lint gate only.

### The root excludes (TL decision, `0c14fee0`)
`analysis_options.yaml` now excludes `bazel-*`, `bazel-*/**` and `documents/**`: never source. Measured on the seeded tree (`parity.md`, last section):
- **Bazel:** the same 15 diagnostics before and after. **All 717 `DartAnalyze` actions run again once** (the root options file is an input of every one), no `DartAnalyzerSummary`.
- **Stock:** 131 diagnostics to 24 (the 107 evidence copies gone). On the unseeded tree the 114 become 7, all real: two in vendored `flow_builder` (deliberately unlinted, `no-dart-analyze` for Bazel), three lints in fixture scripts (difference 2), two pubspec warnings (difference 3).
- **Not excluded, on purpose:** `tool/mcgen`, `tool/gen`, `tool/loc`. They are real source with their own options. Their 4,754 issues in the first run came only from a missing `pub get` in those standalone packages; with `pub get` (as CI gate 6 does for `tool/mcgen`, and as the harness's `stock-setup` does for all three) they report 0 issues. A developer who runs `flutter analyze` at the root needs `pub get` there too.

## Questions 1, 2 and 5: counts (measured; run `T-0097-engineer-counts2` on `2f5c6e5c`, counts-only on a shared machine)
Every wall-clock or CPU figure from this run is **loaded machine, indicative**: load averages of 20 to 130 from T-0096's reproductions. Report: [`documents/evidence/T-0097/counts2.md`](../evidence/T-0097/counts2.md) (`tool/perf/analyzer_report.py`).

### One full check (question 1)
| Build | Spawns | DartAnalyze | DartAnalyzerSummary | DartFormat | DartKernel | DartKernelLink | other | Peak Σfootprint |
|---|---|---|---|---|---|---|---|---|
| B4 clean, arm D (fresh server, no disk cache) | 4,696 | 717 | 348 | 545 | 906 | 508 | 1,672 | 7.8 GiB |
| B4 clean, arm W (14 analyzer workers per mnemonic) | 4,696 | same | | | | | | 14.1 GiB |
| B4 clean, arm A (`--output_groups=dart_analyze,dart_format`: the checks only) | 2,318 | 717 | 300 | 545 | 5 | 0 | 751 | 5.3 GiB |
| B4 null, warm server | 0 | | | | | | | 6.0 GiB (the resident server) |
| B4 null after a server restart | 0 | | | | | | | 1.7 GiB |
| stock `dart analyze`, fresh cache (`SD-clean`) | (one process) | | | | | | | 2.0 GiB |
| stock `dart analyze` / `flutter analyze`, warm cache | | | | | | | | 1.7 / 1.6 GiB |

- **Half of a lint build is not analysis.** `build:lint` adds `dart_analyze,dart_format` to the `default` output group, so `bazel build --config=lint //...` also compiles every kernel module (906), links every test (508), extracts library tags (343) and so on: 2,931 of 4,696 spawns. In CI this costs little (gate 2 has built them on the same server); a developer who runs the lint command alone pays for a full build. **Arm A** (`--output_groups=dart_analyze,dart_format`) asks for the checks only: **2,318 spawns, the same 717 analyses and 545 format checks, peak 5.3 GiB instead of 7.8** (in the TL's window 1 for time).
- **A likely regression since F-0089, to be confirmed by a timed A/B.** F-0089 timed a clean lint at 68 s on 2026-12-05 (rules 0.38, before T-0094 OPT 3). Arm A's clean build took 418 s here on a nearly quiet machine (load 1.9 when it started; counts-only, so indicative), and its critical path is again one app test analysed from source (32 s). The split of the test packages (OPT 3, `1fa40102` → `2193b121`) is the suspect (U-0014); window 6 of the TL's list isolates it.
- **The stock analyzer's peak is about a quarter of Bazel's** (1.6 to 2.0 GiB against 7.8 GiB for a clean lint), and nothing stays resident after it.

### Where the Bazel time goes (question 5)
- **97 % of `DartAnalyze` action time is 268 of 717 actions**: every target whose closure reaches two targets of the split test packages (`mc_test_utils`, 12 targets; `mc_test_steps`, 45; split in T-0094 OPT 3). They are analyzed **over the staged sources of their whole closure** (an app test: 5,335 `.dart` files, the Flutter framework and sky_engine among them, 3,037 of ours), never against summaries: 4,278 of 4,414 s of action time. The other 449 targets use summaries, about 0.3 s each. Reproduced on a two-library workspace with the release archive: upstream draft **U-0014**.
- **Critical path 125 s** of the clean build: one app test's analysis (`comic_route_test`, 73 s under load), after building the rules' analyzer tool from source (44 s: `RULES_DART_TOOLS=source`, F-0093/U-0006; a released prebuilt would remove it).
- **Parallelism: Bazel's default of 4 workers per mnemonic, not a setting of ours.** `.bazelrc` sets no analyzer cap in arm D; the rules declare singleplex workers with no resource estimate; Bazel starts at most 4 per worker key. The samples show 8 analyzer processes in arm D (4 `DartAnalyze`, 4 `DartAnalyzerSummary`) and 21 in arm W. Arm W's cost: peak 14.1 GiB against 7.8 GiB (each source-mode analyzer worker holds about 0.45 GiB). One line, `build:lint --worker_max_instances=DartAnalyze=N --worker_max_instances=DartAnalyzerSummary=N`, to be timed in both arms (window 1); it is cheaper in memory once U-0014 is fixed. Arm T caps both at 2.
- **Scaling with packages:** F-0089 measured an exponent of about 1.0 for lint. The mechanism above explains why it cannot fall below: each new test target re-reads its whole closure.

### After an edit (question 2): what re-ran
| Edit | Spawns | DartAnalyze | Summary | Kernel | Test links | What re-ran |
|---|---|---|---|---|---|---|
| E01 leaf body (`trivia_quiz` bloc) | 43 | 19 | 1 | 1 | 21 | the library, and **18 source-mode tests** (13 app tests, 2 chronicle wiring tests, 3 trivia tests) that a summary would cut off |
| E02 leaf API | 56 | 24 | 2 | 7 | 21 | as E01, plus the app library and its tests |
| E03 core body (`mc_prelude`) | 569 | 251 | 2 | 2 | 311 | **`mc_prelude` and all 250 source-mode targets**; no other library (the summary cut-off works) |
| E04 core API | 1,035 | 465 | 95 | 159 | 311 | every dependent library and test |
| E07 freezed field (regenerated) | 55 | 24 | 2 | 6 | 21 | as E02 |
| E13 BDD scenario (regenerated) | 4 | 1 | 0 | 1 | 1 | `trivia_quiz:bdd_test` only |
| E30 one test file | 5 | 1 | 0 | 1 | 1 | `trivia_quiz:engine_test` only |
| E31 one new lint (build exits 1, as it must) | 40 | 16 | 1 | 1 | 21 | as E01 |

Stock re-analyses the whole root after every edit, against its cache: its edit series is in the run (`SD-E01` …) and the TL's window 3.

## Question 3: memory (sampled, untimed; `tool/perf/sampler.py`, Σ`phys_footprint` of the process tree)
| Run | Peak | What it is |
|---|---|---|
| B4 lint clean, arm D | 7.8 GiB | the largest Σ per class during the build: analyzer workers 3.3, kernel workers 3.4, server 1.7 |
| B4 lint clean, arm W | 14.1 GiB | analyzer workers 9.4 GiB: 21 processes of about 0.45 GiB |
| B4 null build, warm | 6.0 GiB | the resident server and workers, nothing executed |
| B4 null build after a restart | 1.7 GiB | a new server, no worker started |
| B4 edits E01 to E31 | 4.7 to 6.6 GiB | |
| `dart analyze`, fresh cache | 2.0 GiB | one analysis-server process (`stock_analyzer`) |
| `dart analyze` / `flutter analyze`, warm cache | 1.7 / 1.6 GiB | |
| `dart analyze` after an edit (warm cache) | 0.5 to 1.3 GiB | falling run by run as the cache fills; E31's lint reported (infos 8 → 9) |
| B4 clean, arm A | 5.3 GiB | the checks only, no kernels |
| **`flutter analyze` with `bazel-*` links in the root** | **10.1 GiB** | it analyses the output base: 312,964 issues |
| `flutter analyze` with the links and the root excludes | 1.7 GiB | 114 issues, as without the links |

**What stays resident.** After the clean lint build the idle server tree holds **6.0 GiB in 23 processes**: the server 1.1 GiB, 8 kernel (module compiler) workers 2.7 GiB (up to 0.69 each), **8 analyzer workers 1.4 GiB (0.13 to 0.23 each; 4 per mnemonic)**, 4 format workers 0.5 GiB, 2 kernel-link workers 0.2 GiB. After the edit series (fewer workers alive, Bazel shrinks idle pools: `--experimental_shrink_worker_pool`) it is 2.7 GiB in 11 processes, the 3 analyzer workers then up to 0.35 GiB each. Workers do grow with what they analysed, but slowly: an analyzer worker keeps no state between requests at `rules_dart-v0.44.0` (upstream's byte store and sessions add that). The stock analyzer exits and leaves nothing but its cache on disk; the IDE's analysis server (not replaceable, not measured here) is the one that stays.

## Question 6: what "replace" needs in practice
- **One command.** `tool/bazelw build --config=lint //...` checks every target but builds everything as well (question 1). A `tool/analyze.sh` should ask for the two groups only (arm A's `--output_groups=dart_analyze,dart_format`), default to the targets the working tree's changes affect (`tool/ci/affected_tests.sh`'s selector, as CI gate 3 does on branches since T-0081), and take `//...` for everything.
- **Readable output.** The rules' analyzer already prints `flutter analyze`'s shape, one line per diagnostic: `  info - feature/a/lib/x.dart:12:3 - message - rule` (with the workspace path), followed by Bazel's failure lines; a script can keep the diagnostic lines only and sort them. One target's diagnostics are printed together; a file listed by two targets prints twice (the parity check de-duplicates).
- **Exit status.** Any diagnostic fails, as `flutter analyze` (fatal infos on by default); there is no `--no-fatal-infos` equivalent short of a baseline file (`dart_analysis_options` can take one).
- **What stays stock.** The IDE's analysis server; `dart analyze` for `tool/mcgen` (gate 6), and, to add, `tool/gen` and `tool/loc`; and the e2e journeys and fixture scripts until they have targets (question 4, difference 2).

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
`--worker_extra_flag=DartAnalyze=--analysis-cache-dir=<abs dir>` and the same for `DartAnalyzerSummary` (null after restart, E01-E04); `--worker_extra_flag=DartAnalyze=--analysis-fine-dependencies` (E04); and the worker count (arm W, below), which none of this changes.

## Timed results (the TL's windows, quiet machine, mains power)
<!-- TL-TIMED: window 1a (clean B4 arms D and T; stock SD clean and warm, SF warm): table goes here -->
<!-- TL-TIMED: window 1b (clean B4 arms W and A): table goes here -->
<!-- TL-TIMED: window 2 (series:B4: N, NR, E01-E04, E07, E13, E30, E31; resident): table goes here -->
<!-- TL-TIMED: window 3 (stockseries:SD): table goes here -->
<!-- TL-TIMED: window 4 (series:B4:T): table goes here -->
<!-- TL-TIMED: window 5 (stock SF: no links, live links, live links + excludes): table goes here -->
<!-- TL-TIMED: window 6 (A/B of T-0094 OPT 3 on lint: 1fa40102 against 2193b121): table goes here -->

## What is ours to do, what is upstream's (state after T-0097 step 2)
| Gap | Whose | State after step 2 | Validated |
|---|---|---|---|
| `flutter analyze` reads the output base through the `bazel-*` links | ours | **closed**: the root options file excludes `bazel-*`, `bazel-*/**` and `documents/**` (`0c14fee0`) | parity run (Bazel unchanged) and counts run (10.1 → 1.7 GiB); timed in window 5 |
| A lint build is half a full build | ours | **closed**: `--config=lint` asks for `dart_analyze,dart_format` only; `--config=lint_all` (the old meaning) for CI gate 3 and the TL merge gate, the repository's only `build //...` (`a828ce1b`) | rc lines and callers by `tool/test/ci_infra_test.sh`; the seeded control `tool/checks/T-0097-S2_lint_configs.sh` **waits for a build** |
| No developer command beside `flutter analyze` | ours | **closed**: `tool/analyze.sh` (affected targets by default, `--all`, `--stock`; one line per diagnostic; exit 1 on any) (`b1b22df1`) | stubs (`tool/test/analyze_test.sh`, 16 cases); row 8 of the S2 control **waits for a build** |
| Files in no target are not analysed (266) | ours | **closed**: the 27 e2e journeys and 2 drivers are sources of a `manual` flutter_test checked by `dart_analysis_test` (app and sandbox); the 9 fixture scripts are sources of their package's contract test, their 3 lints fixed; the rest (standalone tool packages, evidence, fixtures, vendored code, 2 spike negative fixtures: 303 files) is allow-listed with reasons; CI gate 17 and a TL merge gate fail on any new unlisted file (`3fccc9b2`, `2580ecd6`, `be149121`) | verdict logic by stubs (8 cases); **the new targets and gate 17's first real run wait for a build** |
| `tool/gen` and `tool/loc` analysed by no gate | ours | **closed**: `dart analyze --fatal-infos` in CI gate 6 and the TL merge gates (`89270673`) | both reported 0 issues in the parity run (with `pub get`); the gate itself **waits for a run** |
| Package-level options files ignored by Bazel (19) | ours | **closed**: 13 deleted (12 only included the shared rules; `mc_feature_flow`'s also excluded the untracked `build/`); the 7 left are the three standalone tool packages' (exempt), the shared ruleset (exempt), vendored `flow_builder`'s (exempt) and two (`utility/mc_analysis`, `tool/mc_arch_check`) whose only exclude the root covers; a check in gate 16 and the TL gates fails on any line the root does not say (`99c11eb4`) | stubs and the committed tree (4 cases); the stock/IDE effect is argued below, its run **waits** |
| pubspecs not analysed | accepted | the only diagnostics are two `asset_does_not_exist` for a Bazel-generated asset | — |
| Lints in committed `*.g.dart` reported despite the shared ruleset's exclude | upstream | **filed** as Mivr/ai_rules_dart#238 (U-0013); no effect today | repro on the release archive |
| 268 analyses from source because of the split test packages (97 % of the time) | upstream | **filed** as Mivr/ai_rules_dart#237 (U-0014); merging the packages back would undo OPT 3 | repro on the release archive; window 6 measures the cost |
| Analyzer version drift (pinned 14.5.0 against the SDK's) | upstream, watched | rerun `tool/checks/T-0097-AC2_analyzer_parity.sh` at every rules or Flutter bump | no difference today |
| Analysis parallelism (Bazel's 4 workers per mnemonic) | ours, after timing | arm W in window 1b; one `.bazelrc` line if it pays for its memory | counts only |

**Why deleting the 13 options files changes nothing for the stock analyzer and the IDE (argued; the run waits).** For a file in those packages the analyzer now takes the nearest options file, the root's: the same `include: package:mc_analysis/analysis_options.yaml`, plus the root's excludes (`bazel-*`, `documents/**`, `**/test/fixtures/**`: none of those packages has such a path) and the root's `formatter: trailing_commas: preserve`. The analyzer settings are identical. The formatter setting is new for the IDE and the format gate in those packages, but the Bazel format check already formats them with it (it reads only the root file) and passes, and the format gate passes without it: every file is a fixed point of both, so no file changes. `mc_feature_flow`'s extra `build/**` exclude covered only untracked `flutter build` output. F-0021 had already recommended no per-package files (`flutter pub get` rewrites a Flutter package's own file).

## Recommendation
**Replace `flutter analyze` with the Bazel lint build as the check of record, yes; as the developer's everyday command, not before three fixes.**
- **Already true:** CI gate 3 and the merge gate's lint step are the Bazel analyzer, and it is the same check as `flutter analyze` on every file it covers (question 4).
- **Ours, before a developer is told to stop running `flutter analyze`** (all three done in T-0097 step 2, see the table above; validation waits for a build):
  1. **Cover what Bazel does not see:** a target or `dart_analysis_test` for `app/*/integration_test` and the `utility/mc_fixtures_*/tool` scripts; `dart analyze` of `tool/gen` and `tool/loc` in gate 6; a check that every tracked `.dart` file is in a target or on a short allow-list; one options file (list them all in `//:analysis_config`, or delete the 12 that add nothing).
  2. **A lint-only command:** `build:lint` adds its groups to `default`, so `bazel build --config=lint //...` also compiles and links every kernel (half of its spawns; arm A measures the alternative). A `tool/analyze.sh` that runs `--output_groups=dart_analyze,dart_format` (affected targets by default, as gate 3 on branches) and prints `file:line:col - message - rule` lines as the analyzer already does.
  3. **Keep `flutter analyze` honest in the meantime:** the root excludes (`0c14fee0`) make a developer's `flutter analyze` read the workspace instead of the output base (question 3).
- **The rules':** U-0014 (a split package turns off summaries: 97 % of the analysis time) is the change that decides whether the Bazel check is *faster* than `flutter analyze` after an edit; U-0013 (included excludes ignored) decides whether it can be stricter than the stock one on generated code. The analyzer-version drift is watched by rerunning the parity check at every bump.
- **What stays stock:** the IDE's analysis server (live diagnostics; Bazel cannot replace it), and `dart analyze` for the standalone tool packages (gate 6).
