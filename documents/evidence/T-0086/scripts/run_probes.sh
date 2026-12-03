#!/bin/bash
# T-0086 review round: every mcgen archetype probe under the committed-code
# shape, one after the other (each owns feature/zz_probe). Run from the repo root.
#   MC_BAZEL_STARTUP=--output_base=/tmp/mc-ob-T-0086-eng documents/evidence/T-0086/scripts/run_probes.sh
set -u
E=documents/evidence/T-0086
for p in T-0069-AC3_ld T-0072-AC3_sc T-0073-AC3_sr T-0075-AC3_fw T-0076-AC3_db T-0077-AC3_st T-0078-AC3_ix; do
  tool/mcgen/tool/${p}_probe.sh --out "$E/probes/${p}_probe.md" > "/tmp/mc-T-0086-probe-$p.log" 2>&1
  echo "$p exit=$?"
done
