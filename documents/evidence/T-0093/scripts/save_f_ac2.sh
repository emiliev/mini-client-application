#!/bin/bash
# T-0093-AC4 (gate f) and AC2 evidence.
W=<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839
E=$W/documents/evidence/T-0093
san() { sed -E 's#<home>/ ]+/#<home>/#g; s#/private/tmp/[^ ]*#<tmp>#g; s#/tmp/mc-T-0093[^ ]*#<tmp>#g'; }
for f in "$E"/e2e/*.log "$E"/e2e/e2e-summary.md; do [[ -f "$f" ]] && { san < "$f" > "$f.tmp" && mv "$f.tmp" "$f"; }; done
san < /tmp/mc-T-0093-e2e.log > "$E/e2e/run.log"
cp /tmp/mc-T-0093-simctl-before.txt "$E/e2e/simctl-list-before.txt"; cp /tmp/mc-T-0093-simctl-after.txt "$E/e2e/simctl-list-after.txt"
{ echo "# simctl list devices, before the e2e run and after the boot check"
  if cmp -s /tmp/mc-T-0093-simctl-before.txt /tmp/mc-T-0093-simctl-after.txt; then echo "IDENTICAL ($(wc -l < /tmp/mc-T-0093-simctl-after.txt | tr -d ' ') lines)"; else diff /tmp/mc-T-0093-simctl-before.txt /tmp/mc-T-0093-simctl-after.txt; fi
  echo "simulators named mc-T-0093* now: $(xcrun simctl list devices | grep -c 'mc-T-0093')"; } > "$E/e2e/simctl-diff.txt"
san < /tmp/mc-T-0093-boot.txt > "$E/boot/boot.txt"
san < "$E/boot/build.log" > "$E/boot/build.log.tmp" && mv "$E/boot/build.log.tmp" "$E/boot/build.log"
# AC2: a pin cache with the monorepo and its tags (a local clone of the read-only upstream clone)
P=/tmp/mc-T-0093-pins; rm -rf "$P"; mkdir -p "$P"
git clone --quiet --no-checkout /tmp/mc-T-0093-upstream/ai_rules_dart "$P/ai_rules_dart"
git -C "$P/ai_rules_dart" remote set-url origin https://github.com/Mivr/ai_rules_dart.git
git clone --quiet --no-checkout "$P/ai_rules_dart" "$P/ai_rules_flutter"
git -C "$P/ai_rules_flutter" remote set-url origin https://github.com/Mivr/ai_rules_dart.git
cd "$W" || exit 1
{ echo "# T-0093-AC2: rules_fork.sh on the new pins (empty queue), $(git rev-parse --short HEAD)"
  echo "## .bazelrc.user present: $([[ -e .bazelrc.user ]] && echo yes || echo no)"
  echo; echo "## check, no local clone (offline: nothing fetched for an empty queue)"
  MC_PIN_CACHE=/tmp/mc-T-0093-empty-pins tool/rules_fork.sh check 2>&1 | san; echo "exit=${PIPESTATUS[0]}"
  echo; echo "## check, a pin cache with the monorepo and its tags"
  MC_PIN_CACHE="$P" tool/rules_fork.sh check 2>&1 | san; echo "exit=${PIPESTATUS[0]}"
  echo; echo "## status"
  MC_PIN_CACHE="$P" tool/rules_fork.sh status 2>&1 | san; echo "exit=${PIPESTATUS[0]}"
} > "$E/T-0093-AC2_rules_fork.txt"
cat "$E/T-0093-AC2_rules_fork.txt" | grep -E 'exit=|queue empty|url tag|present'
cat "$E/e2e/simctl-diff.txt"
grep -rl '/Users/[a-z]' "$E" | head -3   # no personal paths left
