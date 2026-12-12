| Control | Result | Detail |
|---|---|---|
| T-0081-AC5 gate 3/10 graph file (.bazelrc) selects //... and the app build is not skipped | PASS | all: '//...', app: '//...' |
| T-0081-AC5 gate 3/10 a change to the CI mechanism selects //... | PASS | all: '//...', app: '//...' |
| T-0081-AC5 gate 3/10 a test-file edit lints only the package's targets and skips the app build | PASS | 1 lint targets; app closure: 'none' |
| T-0081-AC5 gate 10 a BUILD edit of a package in the app's closure does not skip | PASS | closure hit: 23 target(s) |
| T-0081-AC5 gate 10 a bundled image does not skip the app build | PASS | closure hit: 23 target(s) |
| T-0081-AC5 gate 3 a new file in an existing package selects that package's targets | PASS | 3 of its targets |
| T-0081-AC5 gate 3 a file moved between packages selects the targets of both | PASS | formatters: 3, paging: 7 |
| T-0081-AC5 gate 11 a failing app-tagged test in an affected package fails; the unaffected app-tagged test is not run | PASS | exit 1; listed: //feature/trivia/trivia_quiz:engine_test  |
| T-0081-AC5 gate 10 a test-only edit skips the simulator build | PASS | exit 0; 1 summary line(s) |
| T-0081-AC5 gate 10 a compile error in a library of the app's closure fails the build | PASS | exit 1 |
| T-0081-AC5 gate 3 an analyzer error in a changed library fails | PASS | exit 1 |
| T-0081-AC5 gate 3 a public API change that breaks only a dependent (not edited) fails, naming it | PASS | exit 1; dependent named: 6 line(s) |
| T-0081-AC5 gate 3 a format error in a changed test file fails | PASS | exit 1 |
| T-0081-AC5 gate 3 a harmless test edit lints a small set and passes | PASS | exit 0; 1 targets |
