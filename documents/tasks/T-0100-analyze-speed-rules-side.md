# T-0100: Analyze speed, the rules side: upstream `main` as a preview, its opt-in flags, and what is still slow

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015; a narrow Verifier for any rules patch proposed for `main` |
| Branch | `fleet/T-0100-analyze-speed-rules` |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |
| Depends on | T-0097 |
| Related | **[T-0099](T-0099-speed-up-bazel-analyze.md) (the umbrella: read its rules first)**, [F-0100](../findings/F-0100-bazel-analyzer-against-flutter-analyze.md) (question 7 lists upstream's unreleased analyzer changes and their flags), [ADR-0020](../adr/0020-rules-monorepo-release-pins.md), `third_party/rules_patches/README.md`, `tool/rules_fork.sh`, F-0093 (the tools built from source on macOS), F-0084, the drafts U-0013 to U-0016 as models |

## Goal
Find what the rules (`rules_dart`'s `dart_analyze` aspect, its summary action and its analyzer worker tool) can do faster for this project, starting from what upstream has already merged but not released.

## Questions
1. **Upstream `main` as a preview.** Point a private tree at upstream `main` (`3371bd9e` or newer: it holds #334, the fix of our #330; #336; #241; the `perf(analyze)` series) through a local override (`tool/rules_fork.sh`, `.bazelrc.user`; the override is never committed). Does the project build and analyse? List every change the bump will need (flag names, the test asset tree, breaking changes): T-0098 uses that list. If it cannot be made to analyse in reasonable effort, say what blocks it and continue on the current pins with #334 and #336 applied on the fork.
2. **Counts on upstream `main` against today's `main`:** `DartAnalyze` actions in source mode (13 of 721 today), analyses re-run and summed action time after E01, E02, E03, E04, E30 and E31, the clean build's action time by mnemonic and its critical path. Does E03 come back to one or two analyses? What still re-runs after E04 and why?
3. **The opt-in flags, each alone and together:** `--analysis-cache-dir` (the disk tier), `--analysis-fine-dependencies`, `--analysis-cache-mb`, `--analysis-session-min-files` (sessions are kept only for packages of 1,024 files or more: what happens at a threshold our packages reach?). Counts and summed action times; say which cells each should move.
4. **The worker tool itself.** Read its source. What does one `DartAnalyze` request cost before it analyses anything (loading the SDK and Flutter summaries, the 50 or so `.sum` inputs, building a context), and what is kept between requests? One action per test target: 500 of the 721 analyses are tests; could the tests of a package share work? Is a summary byte-identical after a body edit, so that Bazel stops there (E03 re-ran 12 analyses in step 3: which, and why)?
5. **How the tools run on macOS.** We build the rules' tools from source (`--repo_env=RULES_DART_TOOLS=source`, F-0093). Does the analyzer worker then run as a kernel or JIT snapshot instead of an AOT binary? What does that cost per worker start and per request, and how much of the clean 77.6 s is building the tools? Is the macOS problem fixed on upstream `main` (our #191, their #207), so that the prebuilt tools can be used?
6. **Anything else in the rules** that costs time in an analyze build: `DartFormat` (per target, per file), staging, the number of inputs Bazel digests per action, multiplex workers (one analyzer process serving parallel requests with one shared cache, instead of four processes that each load everything).

## Areas you may touch
`third_party/rules_patches/`, the rules flags in `.bazelrc` (own commits), `MODULE.bazel` only for a queue change, your finding F-0101, drafts U-0017 to U-0019. Not `tool/analyze.sh` and not the perf harness beyond appending an edit or a cell (track T-0102 owns them); not BUILD files or packages (track T-0101).

## Acceptance criteria
- **T-0100-AC1:** the preview result: upstream `main` builds and analyses the project, or the list of what blocks it; the list of changes the bump needs.
- **T-0100-AC2:** the counts of question 2 and the flag results of question 3, with commands a reader can rerun.
- **T-0100-AC3:** F-0101 with the ranked candidates in the form T-0099 asks for, questions 4 to 6 answered from the source and from counts, and the timed invocations for the TL.
- **T-0100-AC4:** an upstream draft for every rules-side candidate that upstream `main` does not already have; for anything proposed as a temporary queue patch, `tool/rules_fork.sh check`, the parity check, the seeds control and `tool/checks/tl_merge_gates.sh` pass.

## Log
Append-only, newest last.
- 2026-12-14: Created and dispatched (TL).

## Outcome
