# T-0101: Analyze speed, the project side: what in our build graph and code makes an edit re-analyse more than it must

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015 |
| Branch | `fleet/T-0101-analyze-speed-project` |
| Created | 2026-12-14 |
| Updated | 2026-12-14 |
| Depends on | T-0097 |
| Related | **[T-0099](T-0099-speed-up-bazel-analyze.md) (the umbrella: read its rules first)**, [F-0100](../findings/F-0100-bazel-analyzer-against-flutter-analyze.md), [F-0094](../findings/F-0094-split-test-libraries.md) and T-0094 OPT 3 (how the test libraries were split, and what it did to lint), [F-0099](../findings/F-0099-affected-selection-gotchas.md), `tool/perf/affected.py`, `tool/mcgen` (`buildgen` owns most BUILD files), ADR-0019 |

## Goal
Find the changes to our own targets, dependencies and code that make the analyze command re-run fewer or cheaper analyses, and say what each would buy, in counts.

## How an edit becomes work (what F-0100 established)
Each library or test target has one `DartAnalyze` action and library targets one `DartAnalyzerSummary`. An action re-runs when one of its inputs changes; its inputs include the summaries of its dependency closure. A body edit should change one target's analysis; an API edit changes that target's summary and re-runs every analysis that has it in its closure (E04, `mc_prelude`: 469 of 721). 500 of the 721 analyses are tests.

## Questions
1. **The fan-out map.** For every library target: how many analyses have it in their closure (what an API edit costs) and how many depend on it directly. Rank them. Weight by how often each target's files changed in the git history of `main`, to get the expected analyses re-run per commit, the number a proposal should lower.
2. **Where the fan-out is avoidable:**
   - dependencies declared in a BUILD file that no source of the target imports (write the check; say who owns the BUILD file, `buildgen` or a person);
   - barrels and `export` chains that put a whole package's API into every dependent's closure;
   - core packages that are one target for many libraries (`mc_prelude` and its neighbours): what a per-library split would do to the map, given that the split test packages needed three upstream fixes before they stopped costing time (F-0100, and #334 is still unreleased: targets of one package that depend on each other are analysed from source today);
   - test targets: what each of the 500 tests depends on that it does not use; tests that could share a target without widening the test blast radius T-0094 narrowed.
3. **What is analysed that need not be, without changing what is checked:** generated files (`*.g.dart`, `*.freezed.dart`, the l10n output) as a share of the analysed files and lines; targets analysed twice under two configurations; files listed by two targets.
4. **The rule set's cost.** Which lint rules of `utility/mc_analysis` are expensive here (the stock analyzer on a sample with and without a rule, or the analyzer's own timing output). Report only: removing a rule changes what is checked and is the TL's and the PO's decision.
5. **Simulate before building.** For each candidate, recompute the map of question 1 on the changed graph (a query on a branch or a model of it) and give the before and after for E03, E04 and the expected analyses per commit. Prototype the two or three cheapest with real counts (`tool/perf/run_matrix.py … --counts-only --shared-machine`).

## Areas you may touch
BUILD files, packages, `tool/mcgen` (`buildgen`), a new check under `tool/checks/`, your finding F-0102. Not `.bazelrc`, not `third_party/rules_patches/` (track T-0100), not `tool/analyze.sh` or the perf harness beyond appending an edit (track T-0102). Generated code is committed (ADR-0019): after changing a generator input run `tool/gen.sh <package dir>`.

## Acceptance criteria
- **T-0101-AC1:** the fan-out map as a script under `tool/perf/` or `tool/checks/` with tests named `T-0101-AC1`, and its table in the finding.
- **T-0101-AC2:** the unused-dependency check with tests named `T-0101-AC2`, and its result on `main`.
- **T-0101-AC3:** F-0102 with the ranked candidates in the form T-0099 asks for, each with its simulated before and after, and real counts for the prototyped ones.
- **T-0101-AC4:** for every prototype proposed for `main`: `tool/gen.sh --check --all`, the parity check and `tool/checks/tl_merge_gates.sh` pass, and `bazel test //...` runs the same tests as before.

## Log
Append-only, newest last.
- 2026-12-14: Created and dispatched (TL).

## Outcome
