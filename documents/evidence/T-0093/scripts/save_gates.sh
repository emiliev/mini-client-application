#!/bin/bash
# Copy sanitised gate or CI logs into documents/evidence/T-0093/<name>/ (each < 200 KB).
#   save_gates.sh <log dir> <summary file> <name> <note>
W=<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839
D="$W/documents/evidence/T-0093/$3"
mkdir -p "$D"
san() { sed -E 's#<home>/ ]+/#<home>/#g; s#/private/tmp/[^ ]*#<tmp>#g'; }
for f in "$1"/*; do [[ -f "$f" ]] && san < "$f" > "$D/$(basename "$f")"; done
san < "$2" > "$D/summary.txt"; echo "$4" >> "$D/summary.txt"
for f in "$D"/*; do
  if [[ $(wc -c < "$f") -gt 200000 ]]; then
    { head -c 90000 "$f"; printf '\n\n[... truncated to stay under 200 KB ...]\n\n'; tail -c 90000 "$f"; } > "$f.tmp" && mv "$f.tmp" "$f"
  fi
done
ls "$D" | wc -l
