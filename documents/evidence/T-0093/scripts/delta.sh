#!/bin/bash
# T-0093: the commits between our pins and the target, per module: subjects, breaking bodies, Changelog lines.
cd /tmp/mc-T-0093-upstream/ai_rules_dart || exit 1
OD=54e90085534562902d88a02af0ce07f019740198; OF=9330ed6eb02f9671da6d0de656fd20d92e2eb858
DC=5bdd71e4f72f8dce1c6ea6b44d2565a73a5f6d0f; FC=234c191a826d3967808f4d3dad2a745d0ca479a6
for m in dart flutter; do
  if [[ $m == dart ]]; then R="$OD..$DC"; P=rules_dart; else R="$OF..$FC"; P=rules_flutter; fi
  echo "################ $P: all subjects ($R)"
  git log --no-merges --format='%h %ad %s' --date=short "$R" -- "$P"
  echo
  echo "################ $P: breaking bodies"
  for h in $(git log --no-merges --format='%h %s' "$R" -- "$P" | grep -E '^[0-9a-f]+ [a-z]+(\([^)]*\))?!:' | awk '{print $1}'); do
    echo "=== $h"; git log -1 --format='%s%n%n%b' "$h" | grep -v '^Co-Authored-By:'
  done
  echo
  echo "################ $P: Changelog lines"
  git log --no-merges --format='%h%n%b' "$R" -- "$P" | awk '/^[0-9a-f]{7,}$/ {h=$0; next} /^Changelog:/ {print h" "$0}' | grep -v 'Changelog: skip'
  echo
done
