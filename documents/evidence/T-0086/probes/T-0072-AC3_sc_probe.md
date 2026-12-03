# T-0072-AC3: a throwaway section-detail module

HEAD `b3a34689`

- PASS: mcgen gen zz_sc_probe
- PASS: mcgen wire feature/zz_probe/zz_sc_probe (its flow scope)
- PASS: mcgen buildgen feature/zz_probe/zz_sc_probe
- PASS: tool/gen.sh feature/zz_probe/zz_sc_probe
- PASS: tool/gen.sh --check feature/zz_probe/zz_sc_probe
  - 58 files generated
- PASS: mcgen gen --check zz_sc_probe (idempotent)
- PASS: mcgen gen zz_sc_plain
- PASS: mcgen wire feature/zz_probe/zz_sc_plain (its flow scope)
- PASS: mcgen buildgen feature/zz_probe/zz_sc_plain
- PASS: tool/gen.sh feature/zz_probe/zz_sc_plain
- PASS: tool/gen.sh --check feature/zz_probe/zz_sc_plain
  - 48 files generated
- PASS: mcgen gen --check zz_sc_plain (idempotent)
- PASS: mcgen gen zz_sc_story
- PASS: mcgen wire feature/zz_probe/zz_sc_story (its flow scope)
- PASS: mcgen buildgen feature/zz_probe/zz_sc_story
- PASS: tool/gen.sh feature/zz_probe/zz_sc_story
- PASS: tool/gen.sh --check feature/zz_probe/zz_sc_story
  - 49 files generated
- PASS: mcgen gen --check zz_sc_story (idempotent)
- PASS: bazel build --config=lint //feature/zz_probe/... (mc_analysis, no issue)
- PASS: bazel test //feature/zz_probe/zz_sc_probe/... and zz_sc_plain (uncached)
  - BDD scenarios: 8 passed, 0 failed
  - zz_sc_plain BDD scenarios: 1 passed
  - //feature/zz_probe/zz_sc_probe:architecture_test PASSED
  - //feature/zz_probe/zz_sc_probe:bdd_test PASSED
  - //feature/zz_probe/zz_sc_probe:flow_scope_test PASSED

**PASS T-0072-AC3**
