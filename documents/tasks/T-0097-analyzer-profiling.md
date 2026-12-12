# T-0097: Profile the Bazel analyzer against the stock analyzer (time, memory, parity)

| Field | Value |
|---|---|
| Status | In Progress |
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
