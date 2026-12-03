#!/bin/bash
# T-0084-AC3: builds the seeded package with lint and fix output groups, in summary mode and in
# source mode, and keeps the logs. Usage: seed_run.sh <workspace> <side> <out-dir>
set -u
W="$1"; SIDE="$2"; S="$3"
cd "$W" || exit 1
B=(tool/bazelw --output_base=/tmp/mc-ob-T-0084-$SIDE)
common=(build --config=lint --keep_going --lockfile_mode=error --remote_download_outputs=all
  --output_groups=+dart_analyze,+dart_format,+dart_fix_fixes,+dart_fix_manifest
  --disk_cache= //zz_t0084_seed/...)
"${B[@]}" "${common[@]}" > "$S/seed-$SIDE-summary.log" 2>&1
echo "$SIDE summary exit=$?"
"${B[@]}" "${common[@]}" --@rules_dart//dart:analyzer_summaries=false > "$S/seed-$SIDE-source.log" 2>&1
echo "$SIDE source exit=$?"
