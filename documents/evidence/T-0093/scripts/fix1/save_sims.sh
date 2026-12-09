#!/bin/bash
# Record the interrupted first fix-round e2e run and the manual delete of its simulator.
W=${MC_WORKTREE:-${MC_WORKTREE:?}}
E=$W/documents/evidence/T-0093/fix1
T=/tmp/mc-T-0093-fix-sims
mkdir -p "$E/sims"
cp "$T/before-delete.txt" "$E/sims/simctl-before-delete.txt"
cp "$T/after-delete.txt" "$E/sims/simctl-after-delete.txt"
{
  echo "# The first fix-round e2e run was interrupted"
  echo
  echo "It was started in the background with a 90-minute limit. On a loaded machine it reached target 23 of 24, with no failure logged before that, and was then stopped by SIGTERM (the harness's time limit)."
  echo "tool/e2e_ios.sh's cleanup stopped the runner, but the simulator mc-T-0093-engineer-61555 stayed (Shutdown). It was deleted by hand afterwards:"
  echo
  echo '$ diff simctl-before-delete.txt simctl-after-delete.txt'
  diff "$T/before-delete.txt" "$T/after-delete.txt"
  echo
  echo "mc-T-0093 devices left: $(grep -c mc-T-0093 "$T/after-delete.txt")"
  echo "list after the delete vs the list before the e2e run: $(cmp -s /tmp/mc-T-0093-fix-simctl-before.txt "$T/after-delete.txt" && echo IDENTICAL || echo DIFFERS)"
  echo
  echo "Last lines of the interrupted run:"
  tail -4 /tmp/mc-T-0093-fix-e2e.log | sed -E 's#/Users/[^/ ]+/#<home>/#g'
} > "$E/sims/e2e-interrupted.md"
cat "$E/sims/e2e-interrupted.md"
rm -rf "$E/e2e"
