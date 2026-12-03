# T-0077-AC3: throwaway settings modules

HEAD `b3a34689`

## zz_st_choices
- PASS: mcgen gen zz_st_choices
- PASS: mcgen wire feature/zz_probe/zz_st_choices (its flow scope)
- PASS: mcgen buildgen feature/zz_probe/zz_st_choices
- PASS: tool/gen.sh feature/zz_probe/zz_st_choices
- PASS: tool/gen.sh --check feature/zz_probe/zz_st_choices
  - 38 files generated
- PASS: mcgen gen --check zz_st_choices (idempotent)
- PASS: bazel build --config=lint //feature/zz_probe/zz_st_choices/... (mc_analysis, no issue)
- PASS: bazel test //feature/zz_probe/zz_st_choices/... (uncached)
  - BDD scenarios: 4 passed, 0 failed
  - //feature/zz_probe/zz_st_choices:architecture_test PASSED
  - //feature/zz_probe/zz_st_choices:bdd_test PASSED
## zz_st_index
- PASS: mcgen gen zz_st_index
- PASS: mcgen wire feature/zz_probe/zz_st_index (its flow scope)
- PASS: mcgen buildgen feature/zz_probe/zz_st_index
- PASS: tool/gen.sh feature/zz_probe/zz_st_index
- PASS: tool/gen.sh --check feature/zz_probe/zz_st_index
  - 32 files generated
- PASS: mcgen gen --check zz_st_index (idempotent)
- PASS: bazel build --config=lint //feature/zz_probe/zz_st_index/... (mc_analysis, no issue)
- PASS: bazel test //feature/zz_probe/zz_st_index/... (uncached)
  - BDD scenarios: 3 passed, 0 failed
  - //feature/zz_probe/zz_st_index:architecture_test PASSED
  - //feature/zz_probe/zz_st_index:bdd_test PASSED

**PASS T-0077-AC3**
