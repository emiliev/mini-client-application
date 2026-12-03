#!/bin/bash
# side.sh <checkout> <side> <logdir>: B4, aquery B4/B3, B3, B1 in one fresh output base; then manifest.
set -u
W="$1"; SIDE="$2"; L="$3"
cd "$W" || exit 1
mkdir -p "$L"
OB=/tmp/mc-ob-T-0084-verifier-$SIDE
B=(tool/bazelw --output_base=$OB)
DL=(--remote_download_outputs=all --lockfile_mode=error)
echo "side=$SIDE head=$(git rev-parse HEAD)" > "$L/$SIDE-steps.txt"
"${B[@]}" build --config=lint "${DL[@]}" //... > "$L/$SIDE-B4.log" 2>&1
echo "B4 exit=$?" >> "$L/$SIDE-steps.txt"
"${B[@]}" aquery --config=lint --lockfile_mode=error 'set(//...)' --output=summary > "$L/$SIDE-aquery-B4.txt" 2> "$L/$SIDE-aquery-B4.err"
echo "aquery B4 exit=$?" >> "$L/$SIDE-steps.txt"
"${B[@]}" aquery --output_groups=+dart_analyze,+dart_format --lockfile_mode=error 'tests(//...)' --output=summary > "$L/$SIDE-aquery-B3.txt" 2> "$L/$SIDE-aquery-B3.err"
echo "aquery B3 exit=$?" >> "$L/$SIDE-steps.txt"
"${B[@]}" test "${DL[@]}" //... > "$L/$SIDE-B3.log" 2>&1
echo "B3 exit=$?" >> "$L/$SIDE-steps.txt"
"${B[@]}" build --config=sim "${DL[@]}" //app/mini_client:mini_client_ios > "$L/$SIDE-B1.log" 2>&1
echo "B1 exit=$?" >> "$L/$SIDE-steps.txt"
echo done >> "$L/$SIDE-steps.txt"
