# T-0097 step 3: upstream #242's own tests on the fork (pin 5bdd71e4 plus the full backport, branch fork-full)

Run in the fork's rules_dart/ with its toolchain pinned to Dart 3.13.5 for this run only (its 3.14.2 pub scanner is killed on macOS arm64, U-0006), `--repo_env=RULES_DART_TOOLS=source`, own output base:

```
bazel test --lockfile_mode=off --repo_env=RULES_DART_TOOLS=source //dart/tests/analyzer_summary_fixture/split/... //dart/tests:analyzer_summary_version_test
//dart/tests:analyzer_summary_version_test_test_0                        PASSED in 0.2s
//dart/tests/analyzer_summary_fixture/split:kit_b_default_no_summary_test PASSED in 0.3s
//dart/tests/analyzer_summary_fixture/split:kit_b_summary_file_test      PASSED in 0.3s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_analysis_test PASSED in 0.4s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_default_mode_test PASSED in 0.5s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_mode_test    PASSED in 0.3s
Executed 6 out of 6 tests: 6 tests pass.
```
