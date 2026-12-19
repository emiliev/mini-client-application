#!/bin/bash
# seeded_analyze.sh <bazelw> : --config=analyze --keep_going //... on the error-seeded before and after trees.
BZW="$1"
for side in base after; do
  cd "/tmp/mc-T-0098-engineer-$side" || exit 1
  "$BZW" --output_base="/tmp/mc-ob-T-0098-engineer-$side" build --config=analyze --keep_going //... \
    > "/tmp/mc-T-0098-engineer-seeded2-$side.log" 2>&1
  echo "rc=$?" >> "/tmp/mc-T-0098-engineer-seeded2-$side.log"
  "$BZW" --output_base="/tmp/mc-ob-T-0098-engineer-$side" shutdown
done
