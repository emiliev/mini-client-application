#!/bin/bash
# T-0091-AC3: every first-party flutter_library lists its OWN package's pubspec.yaml in `data`.
# rules_flutter >= 0.31 bundles assets and fonts from pubspecs: the app's asset tool walks the
# pubspec graph through each library's own pubspec. A library without it is skipped silently, and with
# it every asset of the packages behind it (the 72 mc_fixtures_media images, plan 06 delta 23).
# buildgen writes the attribute for generated modules; this check also covers hand-written BUILD files.
# It runs no generator, so it is a CI gate and a TL merge gate (T-0091 fix round).
# The verdict logic is tool/checks/lib/library_pubspec_data.py (tests: tool/test/library_pubspec_data_test.sh).
#   MC_BAZEL_STARTUP=--output_base=... tool/checks/T-0091-AC3_library_pubspec_data.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
q_out="$(mktemp)"; q_err="$(mktemp)"; v_out="$(mktemp)"
trap 'rm -f "$q_out" "$q_err" "$v_out"' EXIT
report "# T-0091-AC3: flutter_library targets list their own pubspec.yaml in data" ""
if ! bzw query --noshow_progress --output=build 'kind("flutter_library rule", //...)' > "$q_out" 2> "$q_err"; then
  report "The query failed; its stderr:" '```'
  report "$(cat "$q_err")"
  report '```'
  finish T-0091-AC3_library_pubspec_data 1
fi
python3 -I "$REPO/tool/checks/lib/library_pubspec_data.py" "$REPO" < "$q_out" > "$v_out"; rc=$?
report "- $(tail -1 "$v_out")"
grep -E '^(MISSING|WRONG) ' "$v_out" | sed 's/^/  - /' | while IFS= read -r l; do report "$l"; done
finish T-0091-AC3_library_pubspec_data "$rc"
