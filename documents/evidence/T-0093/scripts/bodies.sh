#!/bin/bash
cd /tmp/mc-T-0093-upstream/ai_rules_dart || exit 1
for h in c31cbd36 79149042 68af96b8 1862e576 498d29dc 4f7e8428 af4da720 fe2d56a0 effcd91a 81a7b913 1df33fdc 1acb2ec6 17114056 9fd9887f 12966a89 e9f3ad33 37b57fc0 84c3882d 59e21359 c52f796b 8a66c607 041bbf85 72385ee1 8271fa1e; do
  echo "################ $h"
  git log -1 --format='%s%n%n%b' "$h" | grep -v -E '^(Co-Authored-By|Claude-Session):' | head -45
done
