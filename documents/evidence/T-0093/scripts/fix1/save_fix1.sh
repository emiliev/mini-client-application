#!/bin/bash
# T-0093 fix round: copy the re-collected counts and gate (a) into documents/evidence/T-0093/fix1/ (no paths).
set -uo pipefail
W=${MC_WORKTREE:-${MC_WORKTREE:?}}
F="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
E=$W/documents/evidence/T-0093/fix1
mkdir -p "$E/before" "$E/after"
for s in before after; do
  cp "$F/out-$s/spawns-test-clean.txt" "$F/out-$s/junit-dirs.txt" "$F/out-$s/test-targets.txt" "$E/$s/"
  grep -E 'Executed|exit=' "$F/out-$s/test-run.log" > "$E/$s/test-run-summary.txt"
  shasum -a 256 "$F/out-$s/junit-cases.txt" | awk '{print $1"  junit-cases.txt"}' > "$E/$s/junit-cases.sha256"
done
cp "$F/spawndiff.txt" "$E/spawns-by-label.txt"
cp "$F/labeldiff/diff-test.txt" "$E/aquery-diff-test.txt"
cp "$F/labeldiff/diff-app.txt" "$E/aquery-diff-app.txt"
cp "$F/toolbins.txt" "$E/aquery-our-tool-binaries.txt"
cp "$F/mnemonics.txt" "$E/mnemonics-and-suffixes-by-source.txt"
B=$F/out-before; A=$F/out-after
{
  echo "# T-0093-AC3 gate (a), re-run on the merged tree (fix round)"
  echo "before: a clone of origin/main f2eaacdb (old pins, T-0094 OPT 1); after: a clone of the branch at b81d4725 (merge of f2eaacdb + fix commits)."
  echo "Both: a clean test //... (fresh output base, --config=cold: no disk cache), JUnit cases from every testlogs directory."
  echo
  echo "test targets: $(cmp -s "$B/test-targets.txt" "$A/test-targets.txt" && echo IDENTICAL || echo DIFFERS) ($(wc -l < "$B/test-targets.txt" | tr -d ' ') / $(wc -l < "$A/test-targets.txt" | tr -d ' '))"
  echo "JUnit cases: $(cmp -s "$B/junit-cases.txt" "$A/junit-cases.txt" && echo IDENTICAL || echo DIFFERS) ($(wc -l < "$B/junit-cases.txt" | tr -d ' ') / $(wc -l < "$A/junit-cases.txt" | tr -d ' '))"
  echo "non-ok cases after: $(awk -F'\t' '$3 != "ok"' "$A/junit-cases.txt" | wc -l | tr -d ' ')"
  old="$(awk '{print $1}' "$W/documents/evidence/T-0093/before/junit-cases.sha256")"
  new="$(shasum -a 256 "$A/junit-cases.txt" | awk '{print $1}')"
  echo "after vs the first round's 8da1b00d set (before/junit-cases.sha256): $([[ "$old" == "$new" ]] && echo IDENTICAL || echo DIFFERS)"
  echo; echo "## testlogs directories, after"; sed 's/^/  /' "$A/junit-dirs.txt"
  echo; grep -E 'Executed|exit=' "$A/test-run.log"
} > "$E/T-0093-AC3_gate_a_rerun.txt"
cat "$E/T-0093-AC3_gate_a_rerun.txt"
grep -rl "/Users/\|/private/tmp" "$E" | grep -v '/e2e/' | head
