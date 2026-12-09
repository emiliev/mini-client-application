# T-0095: Rules-side test performance: patches and upstream reports

| Field | Value |
|---|---|
| Status | In Progress |
| Owner | crew: Engineer (Opus, worktree) |
| Verification | ADR-0015 **exception (rules patch)**: `/code-review`, one fix round, a narrow Verifier per patch, the TL merge gates, a green CI run, and a timed A/B before a patch stays in the queue |
| Branch | `fleet/T-0095-rules-test-perf-patches` |
| Created | 2026-12-09 |
| Depends on | T-0093 (the pins it patches: `rules_dart-v0.44.0`, `rules_flutter-v0.49.0`), T-0094 step 1 (the evidence), T-0090 (`rules_fork.sh` for the monorepo layout) |
| Related | `documents/evidence/T-0094/step1-*.md`; plan 06 §2.2 (what the update changed for tests); `third_party/rules_patches/README.md`; `documents/upstream/README.md`; F-0093 and U-0006; Q-013 |

## PO request (2026-12-09)
"Have you found any performance issues so far? Patches and reporting upstream issues are appreciated and needed."

## Goal
For each rules-side cost that T-0094 found in `bazel test`, either a patch in our queue with its upstream pull-request draft, or an upstream issue draft with a standalone reproduction. Every draft is ready to file: nothing is filed from this task (Q-013: the PO decides who files).

## The candidates, in order
1. **Per-test `FlutterAssets` and `FlutterExtractLibraryTags`** (`rules_flutter`). 343 actions each in `test //...`, with two distinct asset bundles and one distinct tags output; `FlutterAssets` is the second-largest user of spawn time after the test runs. **Patch:** one asset bundle per distinct asset set and one library-tags action per configuration, shared by the tests that need them. Tests that load no assets should not get a bundle at all, if the rules can know.
2. **Analyzer summaries nothing reads** (`rules_dart`). After T-0094 OPT 1, a test build still runs 285 `DartAnalyzerSummary` actions that no compile, link, import check or test consumes. Find what requests them (an output group, an aspect attached by the test rule or by `.bazelrc`, a dependency of the test macro). If our `.bazelrc` or macros cause it, fix it repo-side and say so; if the rules request them unconditionally, **patch** so they are built only when analysis is asked for.
3. **Every test link stages the whole SDK** (`rules_dart`): the same 16 SDK files, 232 MiB, as inputs of each of the 500 `DartKernelLink` actions, against 5 to 14 MiB of module inputs. Establish what the link reads; a **patch** if the unread files can be dropped or replaced by one shared platform dill; otherwise an issue with the numbers.
4. **Libraries compiled twice across the two test configurations** (71 at v0.44.0; pure-Dart tests against Flutter tests). Upstream has the groundwork (plan 06 §2.2 T3) without the `dart_test` wiring. An **issue** with the list and the counts; a patch only if the wiring is small.
5. **A package's `test/` files are inputs of every test in the package**, and its `pubspec.yaml` too (a `.feature` edit re-runs 7 tests where 1 can observe it). An **issue** asking for a way to narrow test data; note what a repo-side layout change could do instead.
6. **The app and the tests share no compiled library** (167 recompiles in a combined build; `-c dbg` and the app variant against `fastbuild`). Measure what differs between the two configurations' compile actions; an **issue**, or a `.bazelrc` alignment if the difference is ours.
7. **Already drafted, keep current:** U-0006 (macOS: the default Dart 3.14.2 and the prebuilt tools are killed with exit 137, so tools are built from source), U-0001 (codegen re-runs on body-only edits), the asset-loss and l10n opt-out candidates. Give the last two their own draft folders and numbers.

## Rules for a patch
- One fork commit per patch, exported with `tool/rules_fork.sh` into the queue, listed in `MODULE.bazel`; exactly one upstream PR draft per patch (`documents/upstream/U-NNNN-*/` with the patch, the PR text, and a standalone `repro/run.sh` pinned to the upstream tags that shows the cost before and the saving after).
- **Correctness before speed (plan 04 KD-1):**
  - the JUnit case set is unchanged (`tool/perf/junit_cases.py`, every testlogs directory), every test passes, no golden changes;
  - first-party test outputs are unaffected where the patch claims so (state exactly which outputs may differ and why);
  - the fork's own tests for the touched rules pass, with a new fork test for the shared action;
  - an adversarial case per patch: two tests with **different** asset sets still get different bundles; a test whose assets change re-runs; a test that needs a summary still gets it.
- **Counts now, timings later:** actions per mnemonic for a clean `test //...` and for edits E01, E03 and E11, before and after. The TL takes the timed A/B (`tool/perf/run_matrix.py ab`) in a quiet window on AC; a patch that does not pay for itself there is dropped from the queue and kept as a draft.
- The queue is empty today; keeping it small is a goal. Prefer a narrow change upstream is likely to take over a clever one.

## Acceptance criteria
- **T-0095-AC1:** candidates 1 and 2: root cause in the rules' source (file and lines at the pinned version), then a patch or a repo-side fix, with the correctness evidence and the before/after counts. Checks named `T-0095-AC1_*`.
- **T-0095-AC2:** candidate 3: what the link reads, and a patch or an issue.
- **T-0095-AC3:** candidates 4, 5 and 6: issue drafts with standalone reproductions and numbers.
- **T-0095-AC4:** every draft folder is ready to file (issue or PR text, repro, patch where there is one), with no personal paths, hostnames or emails; the upstream index lists them.
- **T-0095-AC5:** the gates pass (`tool/checks/tl_merge_gates.sh`, the whole `tool/ci/ci.sh` locally, `rules_fork.sh check` with the new queue); a finding records what was patched, what was reported and what each is worth in counts.

## Log
- 2026-12-09: Created and dispatched (TL), on the PO's request for patches and upstream reports.
