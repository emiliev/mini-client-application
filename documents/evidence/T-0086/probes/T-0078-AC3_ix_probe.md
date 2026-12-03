# T-0078-AC3: two throwaway interactive modules

HEAD `15a88ec8`

## zz_ix_timed
- PASS: mcgen gen zz_ix_timed
- PASS: mcgen wire feature/zz_probe/zz_ix_timed (its flow scope; an IX flow is not routed yet)
- PASS: mcgen buildgen feature/zz_probe/zz_ix_timed
- PASS: tool/gen.sh feature/zz_probe/zz_ix_timed
- PASS: tool/gen.sh --check feature/zz_probe/zz_ix_timed
  - 73 files after generation
- PASS: mcgen gen --check zz_ix_timed (idempotent)
## zz_ix_untimed
- PASS: mcgen gen zz_ix_untimed
- PASS: mcgen wire feature/zz_probe/zz_ix_untimed (its flow scope; an IX flow is not routed yet)
- PASS: mcgen buildgen feature/zz_probe/zz_ix_untimed
- PASS: tool/gen.sh feature/zz_probe/zz_ix_untimed
- PASS: tool/gen.sh --check feature/zz_probe/zz_ix_untimed
  - 66 files after generation
- PASS: mcgen gen --check zz_ix_untimed (idempotent)
- PASS: bazel build --config=lint //feature/zz_probe/zz_ix_timed/... (mc_analysis, no issue)
- PASS: bazel build --config=lint //feature/zz_probe/zz_ix_untimed/... (mc_analysis, no issue)
- PASS: bazel test //feature/zz_probe/zz_ix_timed/... (uncached)
  - BDD scenarios: 11 passed, 0 failed
  - //feature/zz_probe/zz_ix_timed:bdd_test PASSED
- PASS: bazel test //feature/zz_probe/zz_ix_untimed/... (uncached)
  - BDD scenarios: 8 passed, 0 failed
  - //feature/zz_probe/zz_ix_untimed:bdd_test PASSED

**PASS T-0078-AC3**
