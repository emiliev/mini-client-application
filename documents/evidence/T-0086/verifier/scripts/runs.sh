#!/bin/bash
# usage: runs.sh <worktree> <side>
W="$1"; SIDE="$2"; S="${MC_VERIFY_RUNS:?set MC_VERIFY_RUNS to a scratch directory}"
cd "$W" || exit 1
OB=/tmp/mc-ob-T-0086-verifier-$SIDE
for kind in B1 B3 B4; do
  case "$kind" in
    B1) args=(build --config=sim //app/mini_client:mini_client_ios) ;;
    B3) args=(test //...) ;;
    B4) args=(build --config=lint //...) ;;
  esac
  tool/bazelw --output_base=$OB "${args[@]}" --lockfile_mode=error --remote_download_outputs=all \
    --build_event_json_file="$S/$kind-$SIDE.bep.json" > "$S/$kind-$SIDE.log" 2>&1
  echo "$SIDE $kind exit=$?" >> "$S/status.txt"
done
