#!/bin/bash
# T-0098-AC1: after the bump to rules_dart-v1.1.0 / rules_flutter-v1.1.0 the rules patch queue is empty.
#   - third_party/rules_patches/ai_rules_dart/ and .../ai_rules_flutter/ hold no `*.patch`;
#   - MODULE.bazel names no queue patch (`//third_party/rules_patches/...`) and sets no `patches =` on an
#     override (comments aside);
#   - `tool/rules_fork.sh check` passes (the pin format, and commit, subdir and url tag when a local clone has the
#     pin; it never fetches for an empty queue).
# No Bazel, no network. Not a CI gate (the TL decides that).
#   tool/checks/T-0098-AC1_empty_queue.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
rc=0
report "# T-0098-AC1: the rules patch queue is empty" ""

patches="$(find third_party/rules_patches -name '*.patch' -print | sort)"
if [[ -z "$patches" ]]; then
  report "- queue directories: no \`*.patch\` under \`third_party/rules_patches/\`"
else
  report "- queue directories: **patches present**:" '```' "$patches" '```'
  rc=1
fi

listed="$(grep -v '^[[:space:]]*#' MODULE.bazel | grep -nE '//third_party/rules_patches/|^[[:space:]]*patches[[:space:]]*=' || true)"
if [[ -z "$listed" ]]; then
  report "- MODULE.bazel: no \`patches =\` and no queue patch label"
else
  report "- MODULE.bazel: **lists patches**:" '```' "$listed" '```'
  rc=1
fi

if out="$(tool/rules_fork.sh check 2>&1)"; then
  report "- \`tool/rules_fork.sh check\`: exit 0" '```' "$out" '```'
else
  report "- \`tool/rules_fork.sh check\`: **failed**" '```' "$out" '```'
  rc=1
fi
finish T-0098-AC1_empty_queue "$rc"
