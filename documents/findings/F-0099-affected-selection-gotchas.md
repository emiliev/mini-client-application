# F-0099: Selecting the tests an edit affects: three ways the answer is silently too small

- **Date:** 2026-12-10
- **Author:** crew: Engineer (T-0081)
- **Type:** Gotcha
- **Related:** T-0081, T-0094 (AC6), F-0094, `tool/perf/affected.py`, `tool/ci/ci.sh`

## Summary
- **A file that a BUILD file still lists but that is gone from the tree gives a dangling label.** `bazel query 'tests(rdeps(//..., set(//pkg:lib/gone.dart)))'` does not fail; the missing source file has no edges to its users, so it returned 1 test of 23 (`//tool/l10n_check:workspace_gate_test`, which globs the tree). The selector had mapped a deleted file to its own label, because the label is declared. Since a gate that tests only the selected targets would then pass a tree whose BUILD file points at a missing file, this is a false green.
- **Fix:** a path that is no longer in the tree (a deletion, or the old side of a rename) maps to its package (`//pkg:all`), never to its own label. A new file and a changed BUILD file already did. Control: `tool/checks/T-0081-AC5_affected_selection.sh` rows 4 and 5 (25 tests, where before 1); unit tests `test_T_0081_AC5_a_deleted_file_maps_to_its_package_not_to_its_own_label` and the rename one.
- **Files that decide what CI runs belong to no test's closure.** `tool/bazelw`, `tool/ci/`, `tool/checks/`, `.github/` and the selector itself select nothing, so a branch that changes how tests are selected would be judged by the changed mechanism and run zero tests (its own diff showed "6 label(s), 0 test target(s)"). They are now graph files (`CI_MECHANISM_*` in `affected.py`, one unit test per path).
- **In a GitHub expression `a && 0 || 1` is always 1.** The number 0 is falsy, so `fetch-depth: ${{ env.X == '1' && 0 || 1 }}` never fetched the history, `origin/main` did not exist, the merge base was missing and gate 2 ran `//...` under a green run: the feature was dead and nothing said so. Use the strings `'0'` and `'1'`. `ci.sh` now also raises a `::warning::` annotation and a job-summary line when affected mode is on and no merge base exists.

## Evidence
- Query results on the clone of `ff7b0657`: delete `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart` without touching BUILD, before and after the fix: 1 test, then 25.
- `documents/evidence/T-0081/AC5_controls.md`.

## Implications / actions
- Any "affected" computation must treat a path that is gone as its package, and must treat its own tooling as a graph file.
- A mode that can be switched on by a condition must say loudly when the condition's prerequisite (here, history) is missing: a silent fallback to the safe path hides a dead feature.
- A stub-driven test of the wiring (`tool/test/ci_infra_test.sh`) catches script-level mistakes; only a GitHub run proves the expression and the checkout.
