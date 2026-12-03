#!/bin/bash
# T-0084: the B1-B4 build kinds in one fresh output base for the final patch.
# Usage: after_runs.sh <worktree> <side> <out-dir> <kinds...>
set -u
W="$1"; SIDE="$2"; S="$3"; shift 3
cd "$W" || exit 1
for kind in "$@"; do
  case "$kind" in
    B1) args=(build --config=sim //app/mini_client:mini_client_ios) ;;
    B2) args=(build --config=device //app/mini_client:__mini_client_ios_app_framework) ;;
    B3) args=(test --build_tests_only --test_tag_filters=-ios_integration,-app //...) ;;
    B4) args=(build --config=lint //...) ;;
  esac
  tool/bazelw --output_base=/tmp/mc-ob-T-0084-$SIDE "${args[@]}" --lockfile_mode=error \
    --build_event_json_file="$S/$kind-$SIDE.bep.json" > "$S/$kind-$SIDE.log" 2>&1
  echo "$SIDE $kind exit=$?"
done
