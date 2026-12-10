#!/bin/bash
# T-0094 OPT 3: `tool/gen.sh <package>` alone leaves a buildable tree. A BDD
# suite depends on the shared steps its generated tests import, each its own
# target, so a `.feature` that starts using another shared step needs a new
# dep. On a private clone of HEAD:
#   1. feature/teams/teams_roster (buildgen owns its BUILD file): add
#      "Then nothing overflows" to a scenario; `tool/gen.sh --check` names the
#      stale BUILD file; `tool/gen.sh <pkg>` regenerates and runs buildgen, the
#      BUILD file gains //utility/mc_test_steps:nothing_overflows, and the
#      suite builds and passes.
#   2. spike/bdd_sample (hand-written BUILD file): the same edit; `tool/gen.sh`
#      fails with a MISSING_DEP line naming the label to add, and passes once
#      it is added.
#   tool/checks/T-0094-OPT3_gen_buildable.sh [--out FILE]
# MC_BAZEL_STARTUP=--output_base=<dir> for an own output base (the clone gets
# a fresh one under it otherwise).
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
rc=0
report "# T-0094 OPT 3: tool/gen.sh alone leaves a buildable tree" ""
work="$(mktemp -d /tmp/mc-T-0094-genbuild-XXXXXX)"
CLONE="$work/src"
OB="${MC_BAZEL_STARTUP#--output_base=}"
[[ -n "${MC_BAZEL_STARTUP:-}" ]] || OB="$work/ob"
cleanup() {
  [[ -d "$CLONE" ]] && "$CLONE/tool/bazelw" --output_base="$OB" shutdown > /dev/null 2>&1
  chmod -R u+w "$work" 2> /dev/null
  rm -rf "$work"
}
trap cleanup EXIT
git clone -q --no-hardlinks "$REPO" "$CLONE" || finish T-0094-OPT3 1
git -C "$CLONE" checkout -q --detach "$(git -C "$REPO" rev-parse HEAD)"
report "clone of \`$(git -C "$CLONE" rev-parse --short HEAD)\`"
cd "$CLONE" || finish T-0094-OPT3 1
# The clone needs the workspace resolution tool/gen.sh reads (offline).
fvm dart pub get --offline > /dev/null 2>&1 || { report "- FAIL: pub get in the clone"; finish T-0094-OPT3 1; }
log="$work/log"
add_step() {  # add_step <feature file> <anchor line>
  /usr/bin/python3 -I - "$1" "$2" <<'PY'
import sys
p, anchor = sys.argv[1], sys.argv[2]
s = open(p).read()
assert s.count(anchor) == 1, anchor
s = s.replace(anchor, anchor + "\n    And nothing overflows", 1)
open(p, "w").write(s)
PY
}
LABEL=//utility/mc_test_steps:nothing_overflows

# --- 1. a buildgen-owned BUILD file -----------------------------------------
PKG=feature/teams/teams_roster
grep -q "\"$LABEL\"" $PKG/BUILD.bazel && { report "- FAIL: $PKG already lists $LABEL"; rc=1; }
add_step $PKG/test/feature/teams_roster.feature "    Then I see {'Team not found'}"
tool/gen.sh --check $PKG > "$log" 2>&1
code=$?
report "" "## 1. $PKG (buildgen owns the BUILD file)" \
  "\`tool/gen.sh --check $PKG\` after the edit: exit $code" '```' "$(grep -E 'STALE|GEN_CHECK|BUILD|stale' "$log" | head -6)" '```'
[[ $code != 0 ]] || { report "- FAIL: --check passed on a stale tree"; rc=1; }
tool/gen.sh $PKG > "$log" 2>&1
code=$?
report "\`tool/gen.sh $PKG\`: exit $code" '```' "$(grep -E '^GEN|BUILD' "$log" | head -4)" '```'
[[ $code == 0 ]] || { report '```' "$(tail -20 "$log")" '```'; rc=1; }
if grep -q "\"$LABEL\"" $PKG/BUILD.bazel; then
  report "- the BUILD file now lists \`$LABEL\`"
else
  report "- FAIL: the BUILD file does not list $LABEL"; rc=1
fi
tool/gen.sh --check $PKG > "$log" 2>&1 && report "- \`tool/gen.sh --check $PKG\` passes" \
  || { report "- FAIL: --check fails after tool/gen.sh" '```' "$(tail -10 "$log")" '```'; rc=1; }
tool/bazelw --output_base="$OB" test --lockfile_mode=error //$PKG:bdd_test > "$log" 2>&1
code=$?
report "\`bazel test //$PKG:bdd_test\`: exit $code"
[[ $code == 0 ]] || { report '```' "$(plain "$log" | grep -E 'ERROR|FAILED' | head -8)" '```'; rc=1; }

# --- 2. a hand-written BUILD file -------------------------------------------
PKG=spike/bdd_sample
add_step $PKG/test/feature/greeting_browse.feature "    Then I see {'Goodbye'}"
tool/gen.sh $PKG > "$log" 2>&1
code=$?
report "" "## 2. $PKG (hand-written BUILD file)" "\`tool/gen.sh $PKG\`: exit $code" '```' \
  "$(grep -E 'MISSING_DEP' "$log")" '```'
[[ $code != 0 ]] || { report "- FAIL: tool/gen.sh passed with a missing dep"; rc=1; }
grep -q "MISSING_DEP $PKG/BUILD.bazel: add \"$LABEL\"" "$log" \
  && report "- names the label to add" || { report "- FAIL: no MISSING_DEP line for $LABEL"; rc=1; }
/usr/bin/python3 -I - $PKG/BUILD.bazel "$LABEL" <<'PY'
import sys
p, label = sys.argv[1], sys.argv[2]
s = open(p).read()
anchor = '        "//utility/mc_test_steps:i_see",\n'
assert s.count(anchor) == 1
s = s.replace(anchor, anchor + '        "%s",\n' % label, 1)
open(p, "w").write(s)
PY
tool/gen.sh $PKG > "$log" 2>&1 && report "- with the label added, \`tool/gen.sh $PKG\` passes" \
  || { report "- FAIL: tool/gen.sh still fails" '```' "$(tail -10 "$log")" '```'; rc=1; }
tool/bazelw --output_base="$OB" test --lockfile_mode=error //$PKG:bdd_test > "$log" 2>&1
code=$?
report "\`bazel test //$PKG:bdd_test\`: exit $code"
[[ $code == 0 ]] || { report '```' "$(plain "$log" | grep -E 'ERROR|FAILED' | head -8)" '```'; rc=1; }
cd "$REPO" || true
finish T-0094-OPT3 $rc
