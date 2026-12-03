#!/bin/bash
# T-0084: server heap after a restart and a null build (plan 04 NR), per build kind.
# Usage: nr_heap.sh <worktree> <side> <out-dir> <kinds...>
set -u
W="$1"; SIDE="$2"; S="$3"; shift 3
cd "$W" || exit 1
B=(tool/bazelw --output_base=/tmp/mc-ob-T-0084-$SIDE)
for kind in "$@"; do
  case "$kind" in
    B1) args=(build --config=sim //app/mini_client:mini_client_ios) ;;
    B2) args=(build --config=device //app/mini_client:__mini_client_ios_app_framework) ;;
    B3) args=(test --build_tests_only --test_tag_filters=-ios_integration,-app //...) ;;
    B4) args=(build --config=lint //...) ;;
  esac
  "${B[@]}" shutdown > /dev/null 2>&1
  "${B[@]}" "${args[@]}" --lockfile_mode=error --build_event_json_file="$S/$kind-$SIDE-NR.bep.json" \
    > "$S/$kind-$SIDE-NR.log" 2>&1
  heap=$("${B[@]}" info used-heap-size-after-gc 2>/dev/null)
  echo "$SIDE $kind NR exit=$? used-heap-size-after-gc=$heap"
done
"${B[@]}" shutdown > /dev/null 2>&1
