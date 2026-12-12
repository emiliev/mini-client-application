# T-0097 step 3: split-package summaries keep finding errors

Clone of HEAD `aae6be29`, own output base, no disk cache; `//utility/mc_test_utils:session` (a split library) and `//feature/trivia/trivia_quiz:flow_scope_test` (a dependent of four split libraries).

| Step | Detail | Verdict |
|---|---|---|
| 1. clean: the split library and the test pass; the test is analysed against summaries | exit 0; test: source (695 Flutter framework files staged, 1 summaries) | FAIL |
| 2. an undefined function in the split library fails it | exit 1 | PASS |
| 3. an unknown member of a split library's class, used in the dependent, fails it | exit 1; source (695 Flutter framework files staged, 1 summaries) | FAIL |
| 4. control, flag off: the same seed fails, the test analysed from source | exit 1; source (695 Flutter framework files staged, 1 summaries) | PASS |

RESULT: FAIL
