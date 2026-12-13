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

## 2026-12-13: with #291 and #295 too (fork-full: e5411bb8 #242, 76fa9082 #291, 0bd6d6d6 and bce5b1d8 #295)

Same command and pin. Every test the three commits add is under `//dart/tests/analyzer_summary_fixture/split/...` (`kit_c`: #291's two siblings; `kit_pq`, `kit_xy`: #295's diamond).

```
//dart/tests:analyzer_summary_version_test_test_0                        PASSED in 0.3s
//dart/tests/analyzer_summary_fixture/split:kit_b_default_no_summary_test PASSED in 0.5s
//dart/tests/analyzer_summary_fixture/split:kit_b_summary_file_test      PASSED in 0.2s
//dart/tests/analyzer_summary_fixture/split:kit_c_default_no_summary_test PASSED in 0.6s
//dart/tests/analyzer_summary_fixture/split:kit_c_summary_file_test      PASSED in 0.7s
//dart/tests/analyzer_summary_fixture/split:kit_pq_default_no_summary_test PASSED in 0.3s
//dart/tests/analyzer_summary_fixture/split:kit_pq_summary_file_test     PASSED in 0.7s
//dart/tests/analyzer_summary_fixture/split:kit_xy_default_no_summary_test PASSED in 0.6s
//dart/tests/analyzer_summary_fixture/split:kit_xy_summary_file_test     PASSED in 0.9s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_analysis_test PASSED in 0.4s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_c_analysis_test PASSED in 0.5s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_c_mode_test  PASSED in 1.0s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_default_mode_test PASSED in 0.8s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_mode_test    PASSED in 0.6s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_xy_analysis_test PASSED in 0.5s
//dart/tests/analyzer_summary_fixture/split/user:uses_split_xy_mode_test PASSED in 1.1s
Executed 16 out of 16 tests: 16 tests pass.
```
