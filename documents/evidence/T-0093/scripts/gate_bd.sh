#!/bin/bash
# T-0093-AC3 gates (b) and (d) evidence.
W=<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839
E=$W/documents/evidence/T-0093
cd "$W" || exit 1
LOG=/tmp/mc-T-0093-after/test-run.log
{
  echo "# T-0093-AC3 gate (b): goldens"
  echo "- golden or PNG files changed between 8da1b00d and the branch, outside documents/: $(git diff --name-only 8da1b00d HEAD -- '*.png' '*golden*' ':!documents' | wc -l | tr -d ' ')"
  echo "- committed golden images: $(git ls-files '*goldens/*.png' | wc -l | tr -d ' ')"
  echo "- golden test targets PASSED on the new pins: $(grep -E '^//[^ ]*golden' "$LOG" | grep -c PASSED), not passed: $(grep -E '^//[^ ]*golden' "$LOG" | grep -vc PASSED)"
} > "$E/T-0093-AC3_gate_b_goldens.txt"
cat "$E/T-0093-AC3_gate_b_goldens.txt"
MC_BAZEL_STARTUP=--output_base=/tmp/mc-ob-T-0093-eng tool/checks/T-0091-AC3_no_generator_in_build.sh --out /tmp/mc-T-0093-gate-d.md > /dev/null
echo "gate 13 (no generator) rc=$?"
sed -E 's#<home>/ ]+/#<home>/#g' /tmp/mc-T-0093-gate-d.md > "$E/T-0093-AC3_gate_d_no_generator.md"
grep -E '^- ' "$E/T-0093-AC3_gate_d_no_generator.md"
