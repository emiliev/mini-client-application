#!/bin/bash
# T-0093 fix round, gate (f) part 1: e2e on a private simulator (mc-T-0093-engineer-<pid>, created and deleted
# by tool/e2e_ios.sh), from a pub-mode copy of the merged tree; simctl list before and after.
set -uo pipefail
W=${MC_WORKTREE:-${MC_WORKTREE:?}}
E=$W/documents/evidence/T-0093/fix1/e2e
P=/tmp/mc-T-0093-fix-e2e
cd "$W" || exit 1
mkdir -p "$E"
xcrun simctl list devices > /tmp/mc-T-0093-fix-simctl-before.txt
rm -rf "$P"
tool/e2e/prepare_pub_project.sh --app app/mini_client --out "$P" --env e2e > /tmp/mc-T-0093-fix-prepare.log 2>&1 || { echo "prepare failed"; tail -20 /tmp/mc-T-0093-fix-prepare.log; exit 1; }
proj="$(sed -n 's/^E2E_PROJECT=//p' /tmp/mc-T-0093-fix-prepare.log | tail -1)"
tool/e2e_ios.sh --task T-0093 --role engineer --project "$proj" --evidence-dir "$E" > /tmp/mc-T-0093-fix-e2e.log 2>&1
rc=$?
echo "e2e exit=$rc" >> /tmp/mc-T-0093-fix-e2e.log
xcrun simctl list devices > /tmp/mc-T-0093-fix-simctl-after.txt
echo "e2e exit=$rc"
