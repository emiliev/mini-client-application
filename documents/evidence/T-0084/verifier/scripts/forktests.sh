#!/bin/bash
# forktests.sh <tag> <logdir>: the patch's fork tests (and the touched suites) in the fork checkout.
set -u
TAG="$1"; L="$2"
cd /tmp/mc-verify-T-0084-forkdir/ai_rules_dart || exit 1
<worktree>/tool/bazelw \
  --output_base=/tmp/mc-ob-T-0084-verifier-fork test --lockfile_mode=update --keep_going \
  --test_output=errors --disk_cache= \
  //dart/tests:analyze_pkg_staging_test \
  //dart/tests/shared_pkg_staging_fixture:all \
  //dart/private/tools:directive_guard_test \
  //dart/tests:project_staging_test > "$L/fork-$TAG.log" 2>&1
echo "fork $TAG exit=$?"
grep -E "PASSED|FAILED|NO STATUS|Executed|ERROR:" "$L/fork-$TAG.log" | sed 's#/private/tmp/mc-ob-T-0084-verifier-fork#<OB>#g' | cut -c1-200
