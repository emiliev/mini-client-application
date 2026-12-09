#!/bin/bash
# Sanitise the fix-round e2e evidence and record simctl lists before and after.
W=${MC_WORKTREE:-${MC_WORKTREE:?}}
E=$W/documents/evidence/T-0093/fix1/e2e
san() { sed -E 's#/Users/[^/ ]+/#<home>/#g; s#/private/tmp/[^ ]*#<tmp>#g; s#/tmp/mc-T-0093[^ ]*#<tmp>#g'; }
for f in "$E"/*.log "$E"/e2e-summary.md; do [[ -f "$f" ]] && { san < "$f" > "$f.tmp" && mv "$f.tmp" "$f"; }; done
san < /tmp/mc-T-0093-fix-e2e.log > "$E/run.log"
cp /tmp/mc-T-0093-fix-simctl-before.txt "$E/simctl-list-before.txt"
cp /tmp/mc-T-0093-fix-simctl-after.txt "$E/simctl-list-after.txt"
{ echo "# simctl list devices, before and after the fix-round e2e run"
  if cmp -s /tmp/mc-T-0093-fix-simctl-before.txt /tmp/mc-T-0093-fix-simctl-after.txt; then echo "IDENTICAL ($(wc -l < /tmp/mc-T-0093-fix-simctl-after.txt | tr -d ' ') lines)"; else diff /tmp/mc-T-0093-fix-simctl-before.txt /tmp/mc-T-0093-fix-simctl-after.txt; fi
  echo "simulators named mc-T-0093* now: $(xcrun simctl list devices | grep -c 'mc-T-0093')"; } > "$E/simctl-diff.txt"
cat "$E/simctl-diff.txt"
grep -E "^\| Result" "$E/e2e-summary.md"; grep -c "| PASS |" "$E/e2e-summary.md"
find "$E" -size +200k
grep -rl "/Users/$(id -un)" "$E" | head -3
