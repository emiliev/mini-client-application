#!/bin/bash
# T-0081-AC5, gates 11, 10 and 3 in affected mode: the controls for what each one may skip.
#
#   tool/checks/T-0081-AC5_gates_3_10_11.sh [--out FILE] [--skip-runs]
#
# Private clone, own output base, seeded changes committed on top of a fake `origin/main`; each judged through
# `tool/ci/ci.sh --only N --affected` (the entry point CI uses) or the selector. --skip-runs leaves out the rows
# that build (11, 10 and 3 against Bazel); the selector-level rows still run.
#
#   Gate 11  an app-tagged test in an affected package that fails, fails the gate and only affected app-tagged
#            tests are listed (a second app-tagged test in an unaffected package is not)
#   Gate 10  a test-only edit skips the simulator build; a compile error in a library of the app's closure fails
#            it; a BUILD edit of a closure package, a bundled asset (an image) and a graph file do not skip
#   Gate 3   an analyzer error in a changed library fails; one that only a dependent shows after a public API
#            change fails (the dependent is not edited); a format error in a changed test file fails; a graph
#            file selects //...; a new file in an existing package and a file moved between packages are linted
#            in their (new) packages; a harmless test edit lints a small set and passes
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT=""; RUNS=1
while [[ $# -gt 0 ]]; do
  case "$1" in
    --out) OUT="${2:?--out needs a file}"; shift 2 ;;
    --skip-runs) RUNS=0; shift ;;
    *) echo "usage: $0 [--out FILE] [--skip-runs]" >&2; exit 2 ;;
  esac
done
WORK="$(mktemp -d /tmp/mc-T-0081-g3.XXXXXX)"
CLONE="$WORK/src"
OB="$WORK/ob"
cleanup() {
  [[ -x "$CLONE/tool/bazelw" ]] && (cd "$CLONE" && tool/bazelw --output_base="$OB" shutdown >/dev/null 2>&1)
  chmod -R u+w "$WORK" 2>/dev/null
  rm -rf "$WORK"
}
trap cleanup EXIT
git clone -q --no-hardlinks --no-checkout "$REPO" "$CLONE" || exit 1
git -C "$CLONE" checkout -q --detach "$(git -C "$REPO" rev-parse HEAD)" || exit 1
git -C "$CLONE" update-ref refs/remotes/origin/main HEAD
BASE="$(git -C "$CLONE" rev-parse HEAD)"
g() { git -C "$CLONE" -c user.name=t -c user.email=t@example.com "$@"; }
reset() { g reset -q --hard "${1:-$BASE}" && g clean -qfd; g update-ref refs/remotes/origin/main "${1:-$BASE}"; }
commit() { g add -A && g commit -q -m "seed: $1"; }
select_kind() { (cd "$CLONE" && MC_BAZEL_STARTUP="--output_base=$OB --host_jvm_args=-Xmx3g" tool/ci/affected_tests.sh origin/main --kind "$1" 2>/dev/null); }
gate() {  # gate <name> <n>: ci.sh --only n --affected; log $WORK/<name>.log, summary $WORK/<name>.sum
  (cd "$CLONE" && MC_BAZEL_STARTUP="--output_base=$OB --host_jvm_args=-Xmx3g" MC_CI_LOG_DIR="$WORK/logs-$1" GITHUB_STEP_SUMMARY="$WORK/$1.sum" \
    tool/ci/ci.sh --only "$2" --affected) >"$WORK/$1.log" 2>&1
}
has() { printf '%s\n' "$1" | grep -q -E "$2"; }
FMT=utility/mc_formatters
MONEY="$FMT/lib/src/money.dart"
FTEST="$FMT/test/formatters_test.dart"
TRIVIA=feature/trivia/trivia_quiz
TTEST="$TRIVIA/test/unit/trivia_engine_test.dart"
rows=(); fail=0
row() { local r=PASS; [[ $2 -eq 0 ]] || { r=FAIL; fail=1; }; rows+=("| $1 | $r | $3 |"); echo "$r  $1: $3"; }

# ---- selector-level rows (no build) -----------------------------------------------------------------------
reset; printf '\n# seeded\n' >> "$CLONE/.bazelrc"; commit bazelrc
s=$(select_kind all); a=$(select_kind app)
ok=1; [[ "$s" == "//..." && "$a" == "//..." ]] && ok=0
row "T-0081-AC5 gate 3/10 graph file (.bazelrc) selects //... and the app build is not skipped" $ok "all: '$s', app: '$a'"

reset; printf '\n# seeded\n' >> "$CLONE/tool/ci/ci.sh"; commit ci-mechanism
s=$(select_kind all); a=$(select_kind app)
ok=1; [[ "$s" == "//..." && "$a" == "//..." ]] && ok=0
row "T-0081-AC5 gate 3/10 a change to the CI mechanism selects //..." $ok "all: '$s', app: '$a'"

reset; printf '\n// seeded\n' >> "$CLONE/$FTEST"; commit test-edit
s=$(select_kind all); a=$(select_kind app)
ok=1; has "$s" "^//$FMT:formatters_test$" && ! has "$s" '^//feature/' && [[ -z "$a" ]] && ok=0
row "T-0081-AC5 gate 3/10 a test-file edit lints only the package's targets and skips the app build" $ok "$(printf '%s\n' "$s" | grep -c '^//') lint targets; app closure: '${a:-none}'"

reset; printf '\n# seeded\n' >> "$CLONE/$FMT/BUILD.bazel"; commit build-edit
a=$(select_kind app)
ok=1; [[ -n "$a" ]] && ok=0
row "T-0081-AC5 gate 10 a BUILD edit of a package in the app's closure does not skip" $ok "closure hit: $(printf '%s\n' "$a" | grep -c '^//') target(s)"

reset; printf 'x' >> "$CLONE/utility/mc_fixtures_media/assets/characters/002.png"; commit asset
a=$(select_kind app)
ok=1; [[ -n "$a" ]] && ok=0
row "T-0081-AC5 gate 10 a bundled image does not skip the app build" $ok "closure hit: $(printf '%s\n' "$a" | grep -c '^//') target(s)"

reset; printf 'int newFile = 1;\n' > "$CLONE/$FMT/lib/src/seeded_new.dart"; commit new-file
s=$(select_kind all)
ok=1; has "$s" "^//$FMT:" && ok=0
row "T-0081-AC5 gate 3 a new file in an existing package selects that package's targets" $ok "$(printf '%s\n' "$s" | grep -c "^//$FMT:") of its targets"

reset; g mv "$FMT/lib/src/money.dart" "utility/mc_paging/lib/src/money_moved.dart"; commit move
s=$(select_kind all)
ok=1; has "$s" "^//$FMT:" && has "$s" '^//utility/mc_paging:' && ok=0
row "T-0081-AC5 gate 3 a file moved between packages selects the targets of both" $ok "formatters: $(printf '%s\n' "$s" | grep -c "^//$FMT:"), paging: $(printf '%s\n' "$s" | grep -c '^//utility/mc_paging:')"

if [[ $RUNS -eq 1 ]]; then
  # ---- gate 11 ---------------------------------------------------------------------------------------------
  reset
  python3 - "$CLONE" <<'EOF'
import re, sys
root = sys.argv[1]
for pkg, name in (("feature/trivia/trivia_quiz", "engine_test"), ("utility/mc_paging", "paging_controller_test")):
    p = "%s/%s/BUILD.bazel" % (root, pkg)
    s = open(p).read()
    k = '    name = "%s",\n' % name
    assert k in s, (pkg, name)
    open(p, "w").write(s.replace(k, k + '    tags = ["app"],\n', 1))
EOF
  commit tag-two-tests-app
  g update-ref refs/remotes/origin/main HEAD   # the tagging is in the base: only the next commit is the change
  python3 - "$CLONE/$TTEST" <<'EOF'
import sys
p = sys.argv[1]
s = open(p).read()
j = s.index("{", s.index("void main()")) + 1
open(p, "w").write(s[:j] + "\n  test('T-0081-AC5 seeded app failure', () => expect(1, 2));\n" + s[j:])
EOF
  commit app-test-fails
  gate app11 11; rc=$?
  lst="$WORK/logs-app11/app-tests.txt"
  ok=1
  [[ $rc -ne 0 ]] && grep -q "$TRIVIA:engine_test.*FAILED" "$WORK/app11.log" && grep -q "^//$TRIVIA:engine_test$" "$lst" && ! grep -q 'mc_paging' "$lst" && ok=0
  row "T-0081-AC5 gate 11 a failing app-tagged test in an affected package fails; the unaffected app-tagged test is not run" $ok "exit $rc; listed: $(tr '\n' ' ' < "$lst" 2>/dev/null)"

  # ---- gate 10 ---------------------------------------------------------------------------------------------
  reset; printf '\n// seeded\n' >> "$CLONE/$TTEST"; commit test-only
  gate skip10 10; rc=$?
  ok=1; [[ $rc -eq 0 ]] && grep -q 'skipped: app closure unchanged' "$WORK/skip10.sum" && ok=0
  row "T-0081-AC5 gate 10 a test-only edit skips the simulator build" $ok "exit $rc; $(grep -c 'skipped' "$WORK/skip10.sum") summary line(s)"

  reset; printf '\nint brokenForGate10 = "not an int";\n' >> "$CLONE/$MONEY"; commit compile-error
  gate fail10 10; rc=$?
  ok=1; [[ $rc -ne 0 ]] && grep -q 'closure changed' "$WORK/fail10.sum" && ok=0
  row "T-0081-AC5 gate 10 a compile error in a library of the app's closure fails the build" $ok "exit $rc"

  # ---- gate 3 ----------------------------------------------------------------------------------------------
  reset; printf '\nmcSeed() => 1;\n' >> "$CLONE/$MONEY"; commit analyzer-error
  gate lib3 3; rc=$?
  ok=1; [[ $rc -ne 0 ]] && ok=0
  row "T-0081-AC5 gate 3 an analyzer error in a changed library fails" $ok "exit $rc"

  reset; sed -i.bak 's/static Currency parse(String code)/static Currency parseCode(String code)/' "$CLONE/$MONEY"; rm -f "$CLONE/$MONEY.bak"; commit api-change
  gate api3 3; rc=$?
  ok=1; [[ $rc -ne 0 ]] && grep -q 'store_mapper.dart' "$WORK/api3.log" && grep -q '^//feature/store/store_home:' "$WORK/logs-api3/targets-all-3.txt" && ok=0
  row "T-0081-AC5 gate 3 a public API change that breaks only a dependent (not edited) fails, naming it" $ok "exit $rc; dependent named: $(grep -c 'store_mapper.dart' "$WORK/api3.log") line(s)"

  reset; printf '\nint  mcSeed( )=>1 ;\n' >> "$CLONE/$FTEST"; commit format-error
  gate fmt3 3; rc=$?
  ok=1; [[ $rc -ne 0 ]] && ok=0
  row "T-0081-AC5 gate 3 a format error in a changed test file fails" $ok "exit $rc"

  reset; printf '\n// seeded\n' >> "$CLONE/$FTEST"; commit harmless
  gate ok3 3; rc=$?
  n=$(wc -l < "$WORK/logs-ok3/targets-all-3.txt" 2>/dev/null | tr -d ' ')
  ok=1; [[ $rc -eq 0 && "${n:-0}" -gt 0 && "${n:-0}" -lt 100 ]] && ok=0
  row "T-0081-AC5 gate 3 a harmless test edit lints a small set and passes" $ok "exit $rc; ${n:-?} targets"
fi

echo
{ echo "| Control | Result | Detail |"; echo "|---|---|---|"; printf '%s\n' "${rows[@]}"; } | tee ${OUT:+"$OUT"}
exit $fail
