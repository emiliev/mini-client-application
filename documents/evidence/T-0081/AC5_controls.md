| Control | Result | Detail |
|---|---|---|
| T-0081-AC5 1 leaf body edit | PASS | 23 tests, the feature's own and 17 app-level; others: 'none' |
| T-0081-AC5 2 .bazelrc edit selects everything | PASS | the selector prints '//...' |
| T-0081-AC5 3 docs-only change selects nothing | PASS | the selector prints 'nothing' |
| T-0081-AC5 3 docs-only gate 2 passes and says so | PASS | exit 0; 1 log line(s) |
| T-0081-AC5 4 deleted file still selects its dependents | PASS | 25 tests; the selector prints //... : no |
| T-0081-AC5 5 renamed file still selects its dependents | PASS | 25 tests |
| T-0081-AC5 6 seeded failing test fails gate 2 | PASS | exit 1; affected mode: 2 target(s) (the list is /tmp/mc-T-0081-AC5.I7yV0m/logs-failing/targets-tests-2.txt) |
| T-0081-AC5 7 small passing change passes with a small set | PASS | exit 0; affected mode: 2 target(s) (the list is /tmp/mc-T-0081-AC5.I7yV0m/logs-passing/targets-tests-2.txt) |
| T-0081-AC5 8 no merge base falls back to //... | PASS | exit 0; STUB bazelw test --config=ci //... |
| T-0081-AC5 8 no merge base is loud on GitHub (annotation and job summary) | PASS | annotation: 1, summary lines: 1 |
| T-0081-AC5 9 an edit of the CI mechanism (tool/ci/ci.sh) selects //... | PASS | the selector prints '//...' |
