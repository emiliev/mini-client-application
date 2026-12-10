#!/bin/bash
# T-0081-AC5: the negative controls of the affected-test mode (tool/ci/ci.sh --affected, which CI runs on
# fleet/** pushes and pull requests). Each scenario is a seeded change on a private clone, committed on top of
# a fake `origin/main`, then judged through the same entry points CI uses:
#
#   tool/checks/T-0081-AC5_affected_selection.sh [--out FILE] [--skip-runs]
#
#   1 leaf body edit        a body edit in one leaf feature selects that feature's tests and the app-level
#                           tests that reach it, and no other feature's tests (tool/ci/affected_tests.sh)
#   2 .bazelrc edit         selects //... (the build graph may have changed)
#   3 docs-only change      selects nothing, and `ci.sh --only 2 --affected` passes saying so
#   4 deleted file          still selects the tests that depended on it
#   5 renamed file          so does a rename (the old path's package is not lost)
#   6 seeded failing test   in an affected package: `ci.sh --only 2 --affected` exits non-zero and the failing
#                           test is named in the log (--skip-runs skips 3's gate run, 6 and 7: they run Bazel tests)
#   7 small passing change  a test-file edit: `ci.sh --only 2 --affected` passes and ran a small set
#   8 no merge base         a clone without origin/main (a depth-1 checkout): gate 2 says so and falls back to
#                           //... (a stub bazelw records the command; no build)
#
# The clone and the output base are private and removed, and the server shut down, whatever happens.
# Never touches the checkout. Set MC_T0081_OB to reuse an own output base (it is not removed).
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT=""
RUNS=1
while [[ $# -gt 0 ]]; do
  case "$1" in
    --out) OUT="${2:?--out needs a file}"; shift 2 ;;
    --skip-runs) RUNS=0; shift ;;
    *) echo "usage: $0 [--out FILE] [--skip-runs]" >&2; exit 2 ;;
  esac
done
WORK="$(mktemp -d /tmp/mc-T-0081-AC5.XXXXXX)"
CLONE="$WORK/src"
OB="${MC_T0081_OB:-$WORK/ob}"
cleanup() {
  [[ -x "$CLONE/tool/bazelw" ]] && (cd "$CLONE" && tool/bazelw --output_base="$OB" shutdown >/dev/null 2>&1)
  chmod -R u+w "$WORK" 2>/dev/null
  rm -rf "$WORK"
}
trap cleanup EXIT
git clone -q --no-hardlinks --no-checkout "$REPO" "$CLONE" || exit 1
git -C "$CLONE" checkout -q --detach "$(git -C "$REPO" rev-parse HEAD)" || exit 1
git -C "$CLONE" update-ref refs/remotes/origin/main HEAD   # the base CI measures against
g() { git -C "$CLONE" -c user.name=t -c user.email=t@example.com "$@"; }
reset() { g reset -q --hard "$(g rev-parse refs/remotes/origin/main 2>/dev/null || echo "$BASE")" && g clean -qfd; }
BASE="$(g rev-parse HEAD)"
commit() { g add -A && g commit -q -m "seed: $1"; }
select_tests() { (cd "$CLONE" && MC_BAZEL_STARTUP="--output_base=$OB --host_jvm_args=-Xmx3g" tool/ci/affected_tests.sh origin/main 2>"$WORK/select.err"); }
gate2() {  # gate2 <name>: ci.sh gate 2 in affected mode; its log is $WORK/<name>.log
  (cd "$CLONE" && MC_BAZEL_STARTUP="--output_base=$OB --host_jvm_args=-Xmx3g" MC_CI_LOG_DIR="$WORK/logs-$1" tool/ci/ci.sh --only 2 --affected) >"$WORK/$1.log" 2>&1
}
count() { printf '%s\n' "$1" | grep -c '^//'; }
has() { printf '%s\n' "$1" | grep -q -E "$2"; }

FEATURE=feature/trivia/trivia_quiz
LEAF="$FEATURE/lib/src/domain/engine/scoring.dart"
TESTFILE="$FEATURE/test/unit/trivia_engine_test.dart"
rows=()
fail=0
row() {  # row <name> <0 = ok> <detail>
  local res=PASS
  [[ $2 -eq 0 ]] || { res=FAIL; fail=1; }
  rows+=("| $1 | $res | $3 |")
  echo "$res  $1: $3"
}

# 1
reset
printf '\n// seeded body edit\n' >> "$CLONE/$LEAF"; commit leaf
sel="$(select_tests)"
foreign=$(printf '%s\n' "$sel" | grep '^//' | grep -v -E "^//($FEATURE:|app/)" | tr '\n' ' ')
ok=1; [[ -n "$sel" && "$sel" != "//..." && -z "$foreign" ]] && has "$sel" "^//$FEATURE:engine_test$" && has "$sel" '^//app/' && ok=0
row "T-0081-AC5 1 leaf body edit" $ok "$(count "$sel") tests, the feature's own and $(printf '%s\n' "$sel" | grep -c '^//app/') app-level; others: '${foreign:-none}'"

# 2
reset
printf '\n# seeded\n' >> "$CLONE/.bazelrc"; commit bazelrc
sel="$(select_tests)"
ok=1; [[ "$sel" == "//..." ]] && ok=0
row "T-0081-AC5 2 .bazelrc edit selects everything" $ok "the selector prints '$sel'"

# 3
reset
printf 'seeded\n' >> "$CLONE/documents/STATUS.md"; printf 'x\n' > "$CLONE/documents/seeded-note.md"; commit docs
sel="$(select_tests)"
ok=1; [[ -z "$sel" ]] && ok=0
row "T-0081-AC5 3 docs-only change selects nothing" $ok "the selector prints '${sel:-nothing}'"
if [[ $RUNS -eq 1 ]]; then
  gate2 docs; rc=$?
  ok=1; [[ $rc -eq 0 ]] && grep -q 'nothing to run (PASS)' "$WORK/docs.log" && ok=0
  row "T-0081-AC5 3 docs-only gate 2 passes and says so" $ok "exit $rc; $(grep -c 'nothing to run (PASS)' "$WORK/docs.log") log line(s)"
fi

# 4
reset
g rm -q "$LEAF"; commit delete
sel="$(select_tests)"
ok=1; has "$sel" "^//$FEATURE:engine_test$" && has "$sel" '^//app/' && ok=0
row "T-0081-AC5 4 deleted file still selects its dependents" $ok "$(count "$sel") tests; the selector prints //... : $([[ "$sel" == "//..." ]] && echo yes || echo no)"

# 5
reset
g mv "$LEAF" "${LEAF%.dart}_renamed.dart"; commit rename
sel="$(select_tests)"
ok=1; has "$sel" "^//$FEATURE:engine_test$" && has "$sel" '^//app/' && ok=0
row "T-0081-AC5 5 renamed file still selects its dependents" $ok "$(count "$sel") tests"

if [[ $RUNS -eq 1 ]]; then
  # 6: a test that cannot pass, inserted at the top of the existing main() (a new file would need a BUILD entry)
  reset
  python3 - "$CLONE/$TESTFILE" <<'EOF'
import sys
p = sys.argv[1]
s = open(p).read()
j = s.index("{", s.index("void main()")) + 1
open(p, "w").write(s[:j] + "\n  test('T-0081-AC5 seeded failure', () => expect(1, 2));\n" + s[j:])
EOF
  commit failing-test
  gate2 failing; rc=$?
  ok=1; [[ $rc -ne 0 ]] && grep -q 'engine_test.*FAILED' "$WORK/failing.log" && ok=0
  row "T-0081-AC5 6 seeded failing test fails gate 2" $ok "exit $rc; $(grep -E 'affected mode: [0-9]+ test target' "$WORK/failing.log" | head -1)"

  # 7
  reset
  printf '\n// seeded test-file edit\n' >> "$CLONE/$TESTFILE"; commit test-edit
  gate2 passing; rc=$?
  line="$(grep -E 'affected mode: [0-9]+ test target' "$WORK/passing.log" | head -1)"
  cnt=$(printf '%s' "$line" | sed -E 's/.*mode: ([0-9]+) test.*/\1/')
  ok=1; [[ $rc -eq 0 && "$cnt" =~ ^[0-9]+$ && $cnt -gt 0 && $cnt -lt 100 ]] && ok=0
  row "T-0081-AC5 7 small passing change passes with a small set" $ok "exit $rc; $line"
fi

# 8: no origin/main in the clone: the gate says so and runs //...; a stub bazelw records the command
reset
g update-ref -d refs/remotes/origin/main
mkdir -p "$WORK/stub"
printf '#!/bin/bash\necho "STUB bazelw $*"\n' > "$WORK/stub/bazelw"
chmod +x "$WORK/stub/bazelw"
sed -e "s#^BZW=.*#BZW=$WORK/stub/bazelw#" -e "s#^ROOT=.*#ROOT=$CLONE#" "$CLONE/tool/ci/ci.sh" > "$WORK/stub/ci.sh"
chmod +x "$WORK/stub/ci.sh"
: > "$WORK/nomb.sum"
(cd "$CLONE" && GITHUB_ACTIONS=true GITHUB_STEP_SUMMARY="$WORK/nomb.sum" MC_CI_LOG_DIR="$WORK/logs-nomb" "$WORK/stub/ci.sh" --only 2 --affected) >"$WORK/nomb.log" 2>&1; rc=$?
ok=1; [[ $rc -eq 0 ]] && grep -q 'no merge base' "$WORK/nomb.log" && grep -q 'STUB bazelw test .*//\.\.\.' "$WORK/nomb.log" && ok=0
row "T-0081-AC5 8 no merge base falls back to //..." $ok "exit $rc; $(grep -m1 'STUB' "$WORK/nomb.log")"
ok=1; grep -q '^::warning title=Affected mode inactive' "$WORK/nomb.log" && grep -q 'Warning:.*no merge base' "$WORK/nomb.sum" && ok=0
row "T-0081-AC5 8 no merge base is loud on GitHub (annotation and job summary)" $ok "annotation: $(grep -c '^::warning' "$WORK/nomb.log"), summary lines: $(grep -c 'Warning' "$WORK/nomb.sum")"

# 9: the CI mechanism itself is a graph file: a branch that edits it runs everything
reset
g update-ref refs/remotes/origin/main "$BASE"
printf '\n# seeded\n' >> "$CLONE/tool/ci/ci.sh"; commit mechanism
sel="$(select_tests)"
ok=1; [[ "$sel" == "//..." ]] && ok=0
row "T-0081-AC5 9 an edit of the CI mechanism (tool/ci/ci.sh) selects //..." $ok "the selector prints '$sel'"

echo
{ echo "| Control | Result | Detail |"; echo "|---|---|---|"; printf '%s\n' "${rows[@]}"; } | tee ${OUT:+"$OUT"}
exit $fail
