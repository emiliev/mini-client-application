#!/bin/bash
# T-0097: every tracked .dart file is checked by the Bazel analyzer (a source or entry point of a target that
# `//...` or a `dart_analysis_test` reaches, not tagged `no-dart-analyze`), or is in
# tool/checks/T-0097-S3_dart_files_allowlist.txt with its reason. What Bazel does not see is not analysed by
# CI gate 3 or tool/analyze.sh (F-0100, question 4: 266 such files when this check was written).
# Queries only (no build), so it is a CI gate and a TL merge gate. Verdict logic:
# tool/checks/lib/dart_files_in_targets.py (tests: tool/test/dart_files_in_targets_test.sh).
#   MC_BAZEL_STARTUP=--output_base=... tool/checks/T-0097-S3_dart_files_in_targets.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
t_out="$(mktemp)"; q_out="$(mktemp)"; q_err="$(mktemp)"; v_out="$(mktemp)"; b_out="$(mktemp)"
trap 'rm -f "$t_out" "$q_out" "$q_err" "$v_out" "$b_out"' EXIT
report "# T-0097: every tracked .dart file is analysed by Bazel or allow-listed" ""
git ls-files '*.dart' > "$t_out"
# The targets the aspect checks: `//...` as a build reaches it (no `manual`), the targets a
# dart_analysis_test names (it reaches `manual` ones), less `no-dart-analyze`; their files are `srcs` and `main`.
q='let reached = (kind(".* rule", //...) except attr(tags, "\bmanual\b", //...)) + labels(targets, kind("dart_analysis_test rule", //...)) in let ana = $reached except attr(tags, "no-dart-analyze", //...) in labels(srcs, $ana) + labels(main, $ana)'
if ! bzw query --noshow_progress --lockfile_mode=error --output=label "$q" > "$q_out" 2> "$q_err"; then
  report "The query failed; its stderr:" '```'
  report "$(tail -40 "$q_err")"
  report '```'
  finish T-0097-S3_dart_files_in_targets 1
fi
# T-0097 step 3: no `part` listed by other targets than its library (the case rules patch
# ai_rules_dart/0001's `analyzer_split_summaries` cannot see; see the logic's docstring).
if ! bzw query --noshow_progress --lockfile_mode=error --output=build 'kind(".* rule", //...)' > "$b_out" 2> "$q_err"; then
  report "The rules query failed; its stderr:" '```'
  report "$(tail -40 "$q_err")"
  report '```'
  finish T-0097-S3_dart_files_in_targets 1
fi
python3 -I -B "$REPO/tool/checks/lib/dart_files_in_targets.py" "$REPO/tool/checks/T-0097-S3_dart_files_allowlist.txt" \
  "$t_out" "$q_out" "$b_out" "$REPO" > "$v_out"; rc=$?
grep -E '(tracked .dart files|part directive)' "$v_out" | sed 's/^/- /' | while IFS= read -r l; do report "$l"; done
grep -E '^(UNLISTED|STALE|NOREASON|ANALYSED|CROSSPART) ' "$v_out" | sed 's/^/  - /' | while IFS= read -r l; do report "$l"; done
finish T-0097-S3_dart_files_in_targets "$rc"
