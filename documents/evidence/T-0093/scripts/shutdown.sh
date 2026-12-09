#!/bin/bash
# Shut down every Bazel server T-0093 started; final checks.
W=${MC_WORKTREE:?}
cd "$W" || exit 1
for ob in /tmp/mc-ob-T-0093-eng /tmp/mc-ob-T-0093-gates /tmp/mc-ob-T-0093-before /tmp/mc-ob-T-0093-probe /tmp/mc-ob-T-0093-u0001 /tmp/mc-ob-T-0093-u0006 /tmp/mc-ob-T-0093-u0006b /tmp/mc-ob-T-0093-fix-before /tmp/mc-ob-T-0093-fix-after /tmp/mc-ob-T-0093-fix-gates; do
  [[ -d "$ob" ]] && "$W/tool/bazelw" --output_base="$ob" shutdown >/dev/null 2>&1 && echo "shut down $ob"
done
echo "bazelrc.user: $([[ -e .bazelrc.user ]] && echo present || echo none)"
echo "mc-T-0093 simulators: $(xcrun simctl list devices | grep -c mc-T-0093)"
