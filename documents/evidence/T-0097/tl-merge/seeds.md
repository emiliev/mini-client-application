# T-0097 step 3: split-package summaries keep finding errors

Clone of HEAD `166e6ef0`, own output base, no disk cache; `//utility/mc_test_utils:session` (a split library) and `//feature/trivia/trivia_quiz:flow_scope_test` (a dependent of four split libraries).

| Step | Detail | Verdict |
|---|---|---|
| 1. clean: the split library and the test pass, the test against summaries | exit 0; test: summaries (84 summaries, no framework source) | PASS |
| 2. an undefined function in the split library fails it | exit 1 | PASS |
| 3. an unknown member of a split library's class, used in the dependent, fails it (flag on) | exit 1; summaries (84 summaries, no framework source) | PASS |
| 4. flag off: the same seed fails | exit 1; source (695 Flutter framework files staged, 1 summaries) | PASS |
| 4b. the same seed in a dependent of a diamond (isolation_test: init_flow and test_container both on session) fails it | exit 1; summaries (67 summaries, no framework source) | PASS |
| 5. #242's case: test_container (one sibling dependency) is summarized with the flag, not without | summary actions: flag on 1, off 0 | PASS |
| 6. U-0015's case: session (four sibling dependencies) is summarized with the flag, not without | summary actions: flag on 1, off 0 | PASS |
| 7. (information) session's own analysis, a split library with sibling dependencies (U-0016) | source (695 Flutter framework files staged, 1 summaries) | INFO |

RESULT: PASS
