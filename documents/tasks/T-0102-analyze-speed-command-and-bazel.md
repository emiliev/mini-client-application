# T-0102: Analyze speed, the command and Bazel: where `tool/analyze.sh` spends its time outside the analyzer, and other designs

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015 |
| Branch | `fleet/T-0102-analyze-speed-command` |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |
| Depends on | T-0097, T-0081 (the affected-target selection) |
| Related | **[T-0099](T-0099-speed-up-bazel-analyze.md) (the umbrella: read its rules first)**, [F-0100](../findings/F-0100-bazel-analyzer-against-flutter-analyze.md), [F-0099](../findings/F-0099-affected-selection-gotchas.md), `tool/analyze.sh`, `tool/ci/affected_tests.sh`, `tool/perf/` (`run_matrix.py`, `sampler.py`, `edits.py`), `.bazelrc` |

## Goal
Make the command a developer types faster and lighter with what Bazel and our own script can do, and look for designs other than "one Bazel build per check".

## Questions
1. **Where the wall time goes, end to end.** `tool/analyze.sh` on a warm server after E01, E02, E03, E04, E30, E31 and with nothing changed: the affected-target selection (git and `bazel query`), Bazel's loading and analysis phases with the aspect attached, execution (by mnemonic, from `--profile` and the execution log), and the script's own parsing and printing. The same for `--all`. Add the command as a measurable cell to the harness (same sampler and records as B4), with tests.
2. **Arm A with the summary fixes.** Window 7 timed the full lint build. Give the TL the invocation that times `--config=analyze` and `tool/analyze.sh` for the same cells, with peak and resident memory.
3. **Analyzer worker count, again.** Arm W (14 per mnemonic) was 2.3 times slower when 268 analyses ran from source. With 708 of 721 analyses now cheap, what do 2, 4, 6, 8 and 14 workers for `DartAnalyze` and `DartAnalyzerSummary` do to E04 and to clean? Counts cannot answer this: prepare the arms and the invocation; indicative times are welcome and labelled.
4. **Bazel settings, each with what it should move and what it costs:** multiplex workers if the tool supports them; worker sandboxing; `--jobs`; file-system watching (`--watchfs`); output checking; the disk cache for analysis results (is a check after switching branches free?); how long idle workers stay and how much they hold (`--worker_quit_after_build`, the worker memory limits, the server's heap), since memory is the other half of the PO's question.
5. **Other designs.** At least these, each with its trade-off stated and a prototype where it is cheap:
   - **a hybrid dispatcher:** `tool/analyze.sh` runs the stock analyzer when the affected set is larger than a threshold and Bazel when it is smaller, with the measured crossover; the check of record in CI stays Bazel. Does it give the same diagnostics for the files both look at (the parity check answers that)?
   - **ordered or streamed feedback:** the edited targets' diagnostics first, the dependents after;
   - **a quick mode** that checks the edited targets and their direct dependents only. It changes what is checked locally, so it is reported, with what CI would still catch;
   - **a kept-warm mode** (a watcher that rebuilds the analysis on save);
   - anything else you find.
6. **CI gate 3 and the merge gate's lint step:** do any of the settings above help there (a cold runner, a restored disk cache)?

## Areas you may touch
`tool/analyze.sh` and its tests, `tool/perf/`, `tool/ci/` for gate 3 only, Bazel's own flags in `.bazelrc` (own commits), your finding F-0103, drafts U-0020 and U-0021. Not `third_party/rules_patches/` and not the rules' flags (track T-0100); not BUILD files or packages (track T-0101).

## Acceptance criteria
- **T-0102-AC1:** the harness measures `tool/analyze.sh` end to end and the worker-count arms; tests named `T-0102-AC1`.
- **T-0102-AC2:** the breakdown of question 1 from profiles, with commands a reader can rerun.
- **T-0102-AC3:** F-0103 with the ranked candidates in the form T-0099 asks for, questions 3 to 6 answered, and the timed invocations for the TL (each window under 2 hours).
- **T-0102-AC4:** every prototype in `tool/analyze.sh` is behind an option that is off by default, has tests named `T-0102-AC4`, and leaves the default command's diagnostics and exit status unchanged; `tool/ci/ci.sh --affected` gate 16 and `tool/checks/tl_merge_gates.sh` pass.

## Log
Append-only, newest last.
- 2026-12-14: Created and dispatched (TL).

## Outcome
