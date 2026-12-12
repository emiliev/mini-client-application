#!/bin/bash
# T-0097: no package-level analysis_options.yaml says anything the root one does not. The Bazel analyzer reads
# only the root's (//:analysis_config), so a rule or exclude a package adds for itself would hold in the IDE and
# `flutter analyze` and not in CI gate 3 (F-0100, question 4). No Bazel: part of CI gate 16 and a TL merge gate.
# Logic: tool/checks/lib/options_files.py (tests: tool/test/options_files_test.sh).
#   tool/checks/T-0097-S3_options_files.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
t_out="$(mktemp)"; v_out="$(mktemp)"
trap 'rm -f "$t_out" "$v_out"' EXIT
report "# T-0097: package-level analysis_options.yaml files say nothing the root file does not" ""
git ls-files '*analysis_options.yaml' > "$t_out"
python3 -I -B "$REPO/tool/checks/lib/options_files.py" "$REPO" "$t_out" > "$v_out"; rc=$?
report "- $(tail -1 "$v_out")"
grep -E '^(EXTRA|NOINCLUDE) ' "$v_out" | sed 's/^/  - /' | while IFS= read -r l; do report "$l"; done
finish T-0097-S3_options_files "$rc"
