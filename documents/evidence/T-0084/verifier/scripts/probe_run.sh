#!/bin/bash
# probe_run.sh <workspace> <side> <logdir> <tag>: summary + source mode builds of //zz_verify/..., uncached.
set -u
W="$1"; SIDE="$2"; L="$3"; TAG="$4"
cd "$W" || exit 1
mkdir -p "$L"
B=(tool/bazelw --output_base=/tmp/mc-ob-T-0084-verifier-probe-$SIDE)
common=(build --config=lint --keep_going --disk_cache= --remote_download_outputs=all
  --output_groups=+dart_analyze,+dart_format,+dart_fix_fixes,+dart_fix_manifest //zz_verify/...)
"${B[@]}" "${common[@]}" > "$L/$TAG-$SIDE-summary.log" 2>&1
echo "$SIDE $TAG summary exit=$?"
"${B[@]}" "${common[@]}" --@rules_dart//dart:analyzer_summaries=false > "$L/$TAG-$SIDE-source.log" 2>&1
echo "$SIDE $TAG source exit=$?"
