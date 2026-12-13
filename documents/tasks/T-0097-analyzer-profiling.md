# T-0097: Profile the Bazel analyzer against the stock analyzer (time, memory, parity)

| Field | Value |
|---|---|
| Status | Done 2026-12-13 (what waits for the upstream release is in [T-0098](T-0098-rules-bump-and-second-profiling-round.md)) |
| Owner | crew: Engineer (Opus, worktree) for the harness, the parity check and the counts; the TL for the timed windows |
| Verification | ADR-0015: `/code-review`, one fix round, the TL merge gates |
| Branch | `fleet/T-0097-analyzer-profiling` |
| Created | 2026-12-12 |
| Depends on | T-0093 (the pins), T-0094 OPT 1b (the aspect under `--config=lint` only) |
| Related | F-0089 (lint, old against new rules: 126 s to 68 s clean at 114 packages), F-0097 (test timings and method), T-0081 (lint narrowed to the affected targets on branches), upstream #194 and the unreleased `perf(analyze)` series on upstream `main`, plan 04 |

## PO request (2026-12-12)
"While we're waiting, I want you to start profiling the Bazel analyzer. Our goal is to replace the Flutter analyzer, which consumes a lot of memory and takes a bit of time to complete, with the Bazel analyzer."

## What is being compared
- **Stock:** `fvm flutter analyze` (and `fvm dart analyze`) over the pub workspace: one analysis-server process that resolves every package, every time it runs.
- **Bazel:** `tool/bazelw build --config=lint //...`: the `dart_analyze` aspect of `rules_dart` (one `DartAnalyze` and one `DartAnalyzerSummary` action per target, persistent workers, results cached per target), plus `dart_format`. It is already CI gate 3 and the TL merge gate's lint step; on branches CI narrows it to the affected targets (T-0081).
- **Not in scope as a replacement:** the analysis server inside the IDE (live diagnostics while typing). Bazel cannot replace it; measure its memory once for the record if it is cheap, and say so in the finding.

## Questions, each answered with numbers
1. **Cost of one full check.** Wall time, CPU time and peak memory of the process tree for: stock `flutter analyze` of the whole workspace; Bazel lint clean (no disk cache, fresh server), null (warm server), and null after a server restart. Bazel in arm D and arm T (`--config=budget16`).
2. **Cost after an edit**, the case a developer and CI hit most: a leaf body edit (E01), a leaf API edit (E02), a core body edit (E03, `mc_prelude`), a core API edit (E04), an edit of one test file, and an edit that introduces one lint. Stock re-analyses everything each time; Bazel re-runs the changed target and what depends on its API. Spawns by mnemonic, and which targets re-ran, next to the times.
3. **Memory.** Peak of the tree, and what stays resident afterwards: the Bazel server, each analyzer worker (how many, how large, do they grow with the number of targets analysed), against the stock analyzer's single process. Use `tool/perf/sampler.py` and its process classes; add a class for the stock analyzer's processes.
4. **Parity: is it the same check?** Seed diagnostics and compare what each reports, file by file: an error, a warning, a lint from `analysis_options.yaml`, an info, an unused import, a `// ignore:` that suppresses one, a deprecated-member use across packages; in a library, in a test, in committed generated code, in a file that is in no Bazel target, in `tool/` packages. Exit codes and `--fatal-infos` behaviour. Which `analysis_options.yaml` each uses (`--@rules_dart//dart:analysis_config=//:analysis_config` against the nearest file), excludes, and analyzer plugins if any. Every difference is listed with its cause; a diagnostic the Bazel analyzer misses is a blocker for "replace" and is reported upstream if the cause is in the rules.
5. **Where the Bazel time goes:** by mnemonic (`DartAnalyze`, `DartAnalyzerSummary`, the SDK summary, `DartFormat`), the critical path, the most expensive targets, worker start-up, and how it scales with packages (F-0089 measured an exponent of about 1.0).
6. **What "replace" needs in practice:** one command a developer runs (`tool/analyze.sh`? the affected-mode lint of `tool/ci/ci.sh`?), output as readable as `flutter analyze`'s (file, line, rule), and what stays with the stock tools (the IDE; `tool/mcgen` and `tool/gen`, which are standalone packages analysed by `dart analyze` in gate 6).
7. **What upstream is changing:** read the unreleased `perf(analyze)` series and its `docs/perf` notes on upstream `main` (analyze sessions, replay, fine-grained dependencies; all after `rules_dart-v0.44.0`), say which of our measured costs each addresses, and which of their opt-in flags we should try at the next bump. If cheap, measure upstream `main` through `tool/rules_fork.sh` as a third column (counts first); never leave the fork override in the tree.

## Deliverables
- `tool/perf`: the stock analyzer as a measurable command beside build kind B4 (same sampler, same records), the edits above wired for B4, unit tests.
- `tool/checks/T-0097-AC2_analyzer_parity.sh`: the seeded parity check on a private clone, with its table.
- Counts for every cell; the **TL takes the timed runs** (quiet machine, mains power) with your commands: write the exact invocations into the task file.
- A finding with the tables, the parity result, the memory picture and a recommendation: replace or not, for which uses, and what is missing.
- Upstream issue drafts under `documents/upstream/` (same rules as U-0004 to U-0012: self-contained text, standalone reproduction on the release archives, no personal details) for every rules-side cost or parity gap that is not already fixed on upstream `main`.

## Acceptance criteria
- **T-0097-AC1:** the harness measures the stock analyzer and B4 the same way; tests named `T-0097-AC1`.
- **T-0097-AC2:** the parity check runs on a clone, lists every seeded diagnostic with who reported it, and its table is in the finding.
- **T-0097-AC3:** counts for questions 1, 2 and 5 on the current pins; the timed invocations ready for the TL.
- **T-0097-AC4:** the memory picture (question 3) from sampled runs.
- **T-0097-AC5:** the finding and the recommendation; upstream drafts where a cause is in the rules; the gates pass.

## Constraints
- Own output bases (`/tmp/mc-ob-T-0097-engineer*`) and a private clone for seeded changes; never a shared server; never tracked files left dirty. The T-0096 engineer runs loaded test reproductions today: counts and parity may run beside them, timings may not.
- `fvm flutter` / `fvm dart` only. No simulator.
- Commit after every green step; never push; edit only this task file's Log, new findings, new upstream drafts and code.

## Log
- 2026-12-12: Created and dispatched (TL).
- 2026-12-12 (Engineer): harness and parity check committed (`c8e91713`): `run_matrix.py` measures the stock analyzer with the same `measure()`, sampler, class table and record shape as B4 (cells `stock:*`, `stockseries:*`, `series:B4:T`, resident snapshots after B4's clean build and edits); edits E30 (test file) and E31 (introduces a lint; B4 exits 1 by design); `tool/checks/T-0097-AC2_analyzer_parity.sh`. Tests `T-0097-AC1` (11) and `T-0097-AC2` (9).
- 2026-12-12 (Engineer), **found on a loaded machine (indicative only):** in a checkout with `bazel-*` convenience links in the root, `fvm flutter analyze` walks into the output base: 317,718 issues in 708 s and about 7.4 GB resident, against 4,868 issues (all outside the Bazel targets) in 51 s without the links. Every developer checkout and fleet worktree has those links. To be measured as `stock:SF:warm:links`.
- 2026-12-12 (Engineer): the counts run and the parity run stopped at 09:02: the Mac went on battery (28 %), and the runner refuses builds under 30 %. They resume on mains power.

- 2026-12-12 (Engineer), TL decisions of 09:29 applied: parity run and counts run on mains power from 09:54 (one script; T-0096 loaded the machine, so no timing here is a result). Parity: [`evidence/T-0097/parity.md`](../evidence/T-0097/parity.md); the same check on every file both analyse; the four differences and U-0013 in F-0100. Root excludes (`bazel-*`, `bazel-*/**`, `documents/**`) committed as `0c14fee0`: Bazel's diagnostics identical on the seeded tree, every `DartAnalyze` re-runs once; with live `bazel-*` links `flutter analyze` drops from 312,964 issues and 10.1 GiB to 114 issues and 1.7 GiB. Parallelism: Bazel's default of 4 workers per mnemonic (8 analyzer processes; 21 in arm W, peak 7.8 → 14.1 GiB). Found: 268 of 717 analyses run from source because the test packages are split (97 % of the analysis time; U-0014); a lint build is half a full build (arm A: 4,696 → 2,318 spawns). Counts: [`evidence/T-0097/counts2.md`](../evidence/T-0097/counts2.md), [`counts3.md`](../evidence/T-0097/counts3.md). Finding: F-0100.

### Timed invocations for the TL (T-0097-AC3)
From a dedicated worktree at this branch's HEAD (the harness), building a private clone of `origin/main` (the product); quiet machine, mains power, no other Bazel server. Each window fits the 2-hour cap of a background job; run them in this order, any day:
```
# A clean lint build now takes about 7 minutes (418 s for arm A on a nearly quiet machine, indicative;
# F-0100), not the 68 s of F-0089: the estimates below assume that; split a window if it nears 2 hours.
# Window 1a (about 60 min): question 1, the full check: B4 clean in arms D and T; stock clean and warm.
python3 -I tool/perf/run_matrix.py run --run-id $(date +%Y%m%dT%H%M)-T0097-full --tree origin/main \
  --cells clean:B4:D clean:B4:T stock:SD:clean stock:SD:warm stock:SF:warm
# Window 1b (about 50 min): arms W (14 analyzer workers per mnemonic instead of Bazel's 4) and A (the
# analysis and format groups only, no kernels).
python3 -I tool/perf/run_matrix.py run --run-id $(date +%Y%m%dT%H%M)-T0097-arms --tree origin/main \
  --cells clean:B4:W clean:B4:A
# Window 2 (about 100 min): questions 1 and 2 on a warm server: N x5, NR x3, E01-E04, E07, E13, E30, E31 x5 each,
# and what stays resident (records B4-D-resident-after-*).
python3 -I tool/perf/run_matrix.py run --run-id $(date +%Y%m%dT%H%M)-T0097-series --tree origin/main --cells series:B4
# Window 3 (about 40 min): the stock analyzer after the same edits (warm cache).
python3 -I tool/perf/run_matrix.py run --run-id $(date +%Y%m%dT%H%M)-T0097-stockseries --tree origin/main --cells stockseries:SD
# Window 4 (about 50 min): arm T series.
python3 -I tool/perf/run_matrix.py run --run-id $(date +%Y%m%dT%H%M)-T0097-armT --tree origin/main --cells series:B4:T
# Window 5 (about 40 min): a developer's checkout, on the tree BEFORE the root excludes (2f5c6e5c, the
# commit before "Exclude the bazel-* links ..."): no links, live links, live links with the exclude.
python3 -I tool/perf/run_matrix.py run --run-id $(date +%Y%m%dT%H%M)-T0097-links --tree 2f5c6e5c \
  --cells stock:SF:warm stock:SF:warm:links+excluded
# Window 6 (about 60 min): did T-0094 OPT 3 (the split test packages) make lint slower? (F-0100, U-0014)
python3 -I tool/perf/run_matrix.py ab --run-id $(date +%Y%m%dT%H%M)-T0097-opt3 --base 1fa40102 --head 2193b121 \
  --builds B4 --edits E01 E03 --pairs 4 --clean B4:D --clean-pairs 2 --no-control
```
Every record lands in `tool/perf/perf-out/<run-id>/results.jsonl`; stock records have `build` SF or SD and `issues`.

### Step 2 (TL decisions of 2026-12-12 afternoon): edits done, validation waiting for the TL's go
- 2026-12-12 (Engineer): `ff882016` filed.md for U-0013 (#238) and U-0014 (#237); `a828ce1b` lint = the checks only, lint_all for gate 3 and the TL lint step; `b1b22df1` tool/analyze.sh; `3fccc9b2` the 3 fixture-script lints fixed; `2580ecd6` targets for the e2e journeys and the fixture scripts; `89270673` tool/gen and tool/loc in gate 6; `be149121` gate 17 (every .dart file analysed or allow-listed); `99c11eb4` 13 package-level options files deleted, a check for the rest; F-0100 section and placeholders. Tests without Bazel pass: `tool/test/ci_infra_test.sh` (36), `tool/test/analyze_test.sh` (16), `tool/test/dart_files_in_targets_test.sh` (8), `tool/test/options_files_test.sh` (4), `tool/perf/tests` T-0097 (29).

Commands to run once the timed windows are done, in this order (own output base; nothing timed):
```
OB=/tmp/mc-ob-T-0097-engineer-s2
# 1. the new targets build and the aspect accepts them (e2e_sources is manual: name it; the contract tests with the scripts)
tool/bazelw --output_base=$OB build --lockfile_mode=error --config=lint //app/mini_client:e2e_sources //app/sandbox/universe_sandbox:e2e_sources \
  //utility/mc_fixtures_characters:provider_contract_test //utility/mc_fixtures_media:media_contract_test
tool/bazelw --output_base=$OB test --lockfile_mode=error //app/mini_client:e2e_sources_analysis_test //app/sandbox/universe_sandbox:e2e_sources_analysis_test \
  //utility/mc_fixtures_characters:provider_contract_test //utility/mc_fixtures_comics:provider_contract_test \
  //utility/mc_fixtures_commerce:provider_contract_test //utility/mc_fixtures_discovery:provider_contract_test \
  //utility/mc_fixtures_editorial:provider_contract_test //utility/mc_fixtures_identity:provider_contract_test \
  //utility/mc_fixtures_library:provider_contract_test //utility/mc_fixtures_platform:provider_contract_test //utility/mc_fixtures_media:media_contract_test
# 2. gate 17's first real run (expect 0 problems; fix the allow-list or add targets for anything it names)
MC_BAZEL_STARTUP=--output_base=$OB tool/checks/T-0097-S3_dart_files_in_targets.sh --out documents/evidence/T-0097/s2-dart-files.md
# 3. the lint configs and tool/analyze.sh against seeds (lint, lint_all, test --config=lint; 8 rows)
tool/checks/T-0097-S2_lint_configs.sh --out documents/evidence/T-0097/s2-lint-configs.md
# 4. the older seeded controls of the lint gate, through ci.sh's gate 3 (now lint_all)
tool/checks/T-0094-OPT1_lint_catches_seeds.sh --out documents/evidence/T-0097/s2-opt1.md
tool/checks/T-0081-AC5_gates_3_10_11.sh --out documents/evidence/T-0097/s2-t0081-gates.md
# 5. the deleted options files change nothing: stock analysis and format before (2f5c6e5c) and after (HEAD), on clones
#    (fvm flutter pub get --offline in each; tool/analyze.sh --stock in each; diff the diagnostic lines; tool/checks/lib/format_gate.sh in the HEAD clone)
# 6. gate 6 as CI runs it (tool/gen and tool/loc analysed), then the parity check again on HEAD (S20o now writes a new options file)
tool/ci/ci.sh --only 6
tool/checks/T-0097-AC2_analyzer_parity.sh --out documents/evidence/T-0097/parity-s2.md --json documents/evidence/T-0097/parity-s2.json
# 7. the TL merge gates
tool/checks/tl_merge_gates.sh /tmp/mc-T-0097-gates
```
- 2026-12-12 evening (Engineer), **step 2 validated** on mains power, nothing else running; evidence `documents/evidence/T-0097/s2-*` and `parity-s2.md`:
  - the new targets build; `e2e_sources_analysis_test` (app, sandbox) and the 9 contract tests with the scripts pass; **gate 17's first run**: 5,223 tracked .dart files, 4,920 analysed, 303 allow-listed, 0 problems;
  - `T-0097-S2_lint_configs.sh` PASS (8 rows; its first run failed row 1 because the rules build their own tools as kernels under external labels: the row now counts first-party kernels, `648c77c4`); `T-0094-OPT1` PASS; `T-0081-AC5_gates_3_10_11` PASS (14 rows, gate 3 through `lint_all`);
  - `flutter analyze` before (`be149121`) and after the options-file deletions: identical (4 diagnostics); the format gate passes and changes nothing; gate 6 passes with tool/gen and tool/loc; `tool/analyze.sh --base HEAD` on a real one-lint edit: exit 1, one line, 242 affected targets;
  - parity on HEAD: the same 22 seed verdicts; the unseeded tree's stock-only diagnostics are 4 (the vendored `flow_builder` and the generated asset), the fixture-script lints gone;
  - `tool/checks/tl_merge_gates.sh`: **RESULT: ALL GATES PASSED** (29 gates), 0 dirty files; `tool/ci/ci.sh` and `tool/ci/ci.sh --affected`: 17 of 17 PASS each, 0 dirty files.
  - Gotcha: the first gate run failed `ci_infra` (two SIGINT cases of the T-0081 gen.sh test) because the script was started with `nohup … &`: a background job starts with SIGINT ignored, and a non-interactive shell cannot un-ignore it, so the test's SIGINT never reached `gen.sh`. Rerun with SIGINT restored to the default (a `python3` exec wrapper): all pass. Not a defect of the test or the script; a way to run them that cannot pass.
- F-0100 rewritten from the TL's timed windows (summary, questions 1, 2, 3, 5, the table of ours and upstream's, the recommendation); `timed-summary.md` and `timed-records.tsv` in the evidence. Arm W: the counts show the same 717 and 348 analyzer actions in arms D and W (no duplicated work); the summed DartAnalyze action time was 2.5× and the analyzer CPU 4.4× (timed 5.3×): each action costs more under 28 analyzer processes; the mechanism (contention, or the VM's collector threads) is a guess.
- 2026-12-12 night (Engineer), **review fix round** (TL `/code-review` of `5ef635bd`), on branch `fleet/T-0097-analyzer-profiling-s2fix` from `5ef635bd` (step 3's commits are on the task branch after `5ef635bd` and are not in it): `--config=lint` keeps its meaning (the checks plus everything `//...` builds) for gate 3, the TL gates and every other caller; the checks alone are `--config=analyze` (`tool/analyze.sh`); `lint_all` is gone. `tool/analyze.sh` adds the `manual` targets of the selected `dart_analysis_test`s (the e2e journeys), keeps workspace paths of files to format, prints the other build errors and keeps the log when the analysis is incomplete, takes target patterns, leaves no temporary directory; gate 17 says per file which commands cover it; the options check fails on a package file without the shared include; `**/build/**` joins the root excludes; arm A's bounds drop the kernel groups. Validated on `fbcf55fd` (SIGINT at its default): S2 control 9/9 (row 9: a lint in an e2e journey makes `tool/analyze.sh` exit 1), OPT1, T-0081 gates 3/10/11, gate 17 (4,920 analysed, 29 of them only through a dart_analysis_test, 303 allow-listed, 0 problems), **tl_merge_gates.sh ALL GATES PASSED (29), 0 dirty files**, `ci.sh` and `ci.sh --affected` 17/17, 0 dirty files. Evidence: `s2-*` (replaced).
- 2026-12-12 late (Engineer), **step 3, state at stop** (PO pause; nothing running, no server left):
  - Merged the fix round `994b671e` into the task branch (`844f92c7`). Queue patch `ai_rules_dart/0001` (upstream #242, message and author kept) trimmed to the three files the release archive ships (`07b78c56`; the archive has no `ai-docs/` and no `dart/tests/`, so the first export failed every fetch); `rules_fork.sh check` passes and Bazel fetches it. Flag `analyzer_split_summaries` on in `.bazelrc`.
  - **Fork tests:** upstream #242's 6 tests pass on the fork (pin + full backport, Dart pinned to 3.13.5 for the run): `s3-fork-tests.md`.
  - **Counts (`s3-counts4.md`, counts-only):** with the patch and the flag, **268 of 719 `DartAnalyze` still run in source mode** (96 % of the action time), summaries 353 against 348; E01/E02/E03 re-run the same targets as without it. Why: 14 of the 65 library targets of `mc_test_utils` and `mc_test_steps` still build no summary, every one that depends on two or more siblings of its package (`:session` among them, which nearly every Flutter test reaches): `_summary_sibling_conflicts` marks the package `conflict:`, which #242 did not change (unchanged on upstream `main` `c556088b`). Reproduced on three libraries against upstream `main` at #242: new draft **U-0015** (`07bfb383`).
  - **Seeds:** the first run of `T-0097-S3_split_summaries_seeds.sh` failed rows 1 and 3 only because it expected summary mode (the errors were found in every row: `s3-seeds-first-run.md`); the control is rewritten (uncommitted rows now committed: summary actions of `test_container` with and without the flag; session as information) and **not yet re-run**.
  - **Parity** on HEAD with the patch: unchanged (22 seeds, same verdicts; `parity-s3.md`). **Gate 17** with the cross-target `part` check: 725 part directives, 0 apart; 0 problems (`s3-gate17.md`).
  - **Recommendation for the TL:** the patch, as it stands, buys nothing measurable here (counts above); keep it out of `main` until U-0015 is answered, or drop it. Window 7 is therefore optional; if wanted, a short one: `python3 -I tool/perf/run_matrix.py ab --run-id $(date +%Y%m%dT%H%M)-T0097-w7 --base 994b671e --head fleet/T-0097-analyzer-profiling --builds B4 --edits E01 E03 --pairs 2 --clean B4:D --clean-pairs 1 --no-control` (about 80 minutes; both sides should match).
  - **Next commands:** merge `origin/main` (`d4aaa539`) into the task branch; re-run `tool/checks/T-0097-S3_split_summaries_seeds.sh --out documents/evidence/T-0097/s3-seeds.md`; F-0100 section on step 3 (the counts, U-0015); `tool/checks/tl_merge_gates.sh` started with SIGINT at its default; hand off "T-0097 STEP 3 READY".
- 2026-12-13 (Engineer), **step 3 continued** (TL message of the morning). On AC power.
  - **Merge:** merged `origin/main` `0162f056` (`9e919e58`). U-0015's `filed.md` and the "Filed" line added (#283, fixed by #291; `c55b2b94`).
  - **Queue patches** (`07669860`):
    - #291 (`ee5a95f3`) is `ai_rules_dart/0002`. It needs no other unreleased commit.
    - #295 is `0003-0004` (`b54f2a49` for the diamond, `193d770f` for the docs). It is merged on upstream `main`; #292 was only its issue.
    - Each patch keeps upstream's message and author and is trimmed to what the archive ships. The README says all four leave at the next bump.
    - `rules_fork.sh check`: 4 apply.
  - **Counts** (`s3-counts5.md`, counts-only, HEAD `07669860`):
    - 65 of 65 split library targets build a summary.
    - **13 of 721 `DartAnalyze` actions remain in source mode**, against 268 of 719 with `0001` alone. Source mode is now 45 % of 222 s of action time, against 96 % of 2,174 s.
    - The clean critical path went from 66.1 s to 34.4 s.
    - Analyses re-run, against `s3-counts4.md`: E01 1 (was 19), E02 25 (25), E03 12 (251), E04 469 (467).
    - The 13 are split libraries with a sibling dependency analysing themselves: `_own_keys_conflict`. It is unchanged on upstream `main` at `e92518c8`, and the repro reproduces it there. New draft **U-0016**.
  - **Seeds control** (rewritten: summary mode asserted for the dependents; row 4b, a diamond dependent, `isolation_test`; row 6, `session` summarized only with the flag; row 7 for information): **PASS** (`s3-seeds.md`).
  - **Parity** on HEAD: identical to `parity-s3.md` beyond its header (`parity-s3b.md`).
  - **Fork tests:** upstream's own tests of #242, #291 and #295 on `fork-full` (Dart pinned to 3.13.5 for the run, reverted): 16 of 16 pass (`s3-fork-tests.md`).
  - **Window 7, the tooling proven:** an untimed counts-only `ab` (`--base 0162f056 --head HEAD --builds B4 --edits E01 --pairs 4 --clean`) ran in 884 s and completed 4 of 4 pairs. E01 spawns: A 45, B 25. The harness left no clone or output base behind.
  - **Window 7 invocation for the TL** (timed, quiet machine, mains power). Split in two, because one run is estimated (inferred from windows 2 and 6) at well over two hours:
```bash
# 7a: clean and the leaf edits (about 50 minutes)
python3 -I tool/perf/run_matrix.py ab --run-id $(date +%Y%m%dT%H%M)-T0097-w7a --base 0162f056 \
  --head fleet/T-0097-analyzer-profiling --builds B4 --edits E01 E02 --pairs 4 --clean B4:D --clean-pairs 2 --no-control
# 7b: the core edits (about 85 minutes; side A spends about 380 s per E03 or E04 build)
python3 -I tool/perf/run_matrix.py ab --run-id $(date +%Y%m%dT%H%M)-T0097-w7b --base 0162f056 \
  --head fleet/T-0097-analyzer-profiling --builds B4 --edits E03 E04 --pairs 4 --clean --no-control
```
    `--no-control`: the rules differ between the sides, so every cell may move. Expected from the counts (inferred, not measured): clean and E01 move the most. E03 and E04 stay bounded by the source-mode chain `session` → `test_container` → `init_flow` until U-0016 is fixed.
- 2026-12-13 (TL), **window 7 timed** (11:54 to 14:00, mains power, quiet, no build discarded; `0162f056` against `99498774`): clean 433.6 s to 77.6 s; E01 60.2 s to 0.9 s; E02 60.7 s to 2.0 s; E03 374.3 s to 15.7 s; E04 385.5 s to 36.2 s. Decision: the four patches and the flag go to `main` until the release replaces them. U-0016 filed as upstream #330.
- 2026-12-13 (TL), **step 3 merged** (`99a71ee1`) after `/code-review` (one nit: gate 17's `part` check matched single-quoted directives only; fixed in the merge). No narrow Verifier for the rules patches (deviation, P-150 b); instead the seeds control (7 of 7), the parity check (the same 22 verdicts) and the merge gates (29, 504 tests, 0 dirty files) on the merge result: `documents/evidence/T-0097/tl-merge/`. Pushed (`d0f9aa1b`). CI on `main` green: 17 gates in 697 s, the lint gate 96 s (1,620 s and 2,722 s in the two earlier pushes that re-ran every analysis).
- 2026-12-13 (TL), **upstream, 16:24 and 16:47 UTC:** #238 closed as fixed by their PR #241 and #330 by their PR #334, both on upstream `main`, unreleased. No fifth backport (31 files on top of another unreleased change); the release brings them.
- 2026-12-13 (TL): **closed.**

## Outcome
- **AC1 to AC5 met.** Harness and tests (`T-0097-AC1`), parity check (`T-0097-AC2`, 22 seeds), counts and the TL's timed windows 1a to 7, the memory picture, [F-0100](../findings/F-0100-bazel-analyzer-against-flutter-analyze.md) with the recommendation, upstream reports U-0013 to U-0016 (#238, #237, #283, #330: all fixed on upstream `main`).
- **Answer to the PO's question:** the stock analyzer was slow and heavy only because it walked the `bazel-*` links (227 s, 9.4 GiB); with the root excludes it takes 3.9 s and 0.55 GiB after an edit. The Bazel lint build is the same check and stays the check of record. `tool/analyze.sh` is faster than the stock analyzer after leaf edits (0.9 to 2.0 s) and slower after core edits (15.7 to 36.2 s) until the release with #334; it needs more memory in every case.
- **Shipped on `main`:** the root excludes; `--config=analyze` and `tool/analyze.sh`; CI gate 17 with its allow-list; the options-file check; gate 6 for `tool/gen` and `tool/loc`; queue patches `ai_rules_dart/0001` to `0004` with the flag (temporary).
- **Left open, all in [T-0098](T-0098-rules-bump-and-second-profiling-round.md) part 2, all waiting for the release:** the lint timings on the released rules (core edits above all); E07, E13, E30 and E31 again; `tool/analyze.sh` and arm A with the summary fixes, time and memory, which window 7 did not run; upstream's two opt-in analyzer flags as arms; the parity check after #241 and #336. Not planned: the IDE analysis server's memory. Small follow-ups: P-150 (a), (b).
