#!/bin/bash
# T-0097 step 3: with upstream #242, #291, #295 and #334 (rules_dart >= 0.45.0; queue patches until T-0098) and
# `--@rules_dart//dart:analyzer_split_summaries=true` (.bazelrc), every split library gets a summary, its dependents
# are analysed against summaries, and an analyzer error is still found in a split library, in a dependent of several
# split libraries and in a dependent of a diamond of them, with the flag on and off.
#
#   tool/checks/T-0097-S3_split_summaries_seeds.sh [--out FILE]
#
# On a private clone of HEAD, own output base, no disk cache:
#   1. clean: `build --config=lint` of //utility/mc_test_utils:session (a split library) and
#      //feature/trivia/trivia_quiz:flow_scope_test (it reaches session, backend_harness, init_flow, test_container:
#      four targets of the split package) passes, and the test is analysed against summaries (#291, U-0015);
#   2. an undefined function in utility/mc_test_utils/lib/session.dart fails the session target;
#   3. a call of a member McTestSession does not have, in the test, fails it with undefined_method;
#   4. the same with the flag off;
#   4b. the same seed in //utility/mc_test_utils:isolation_test, a dependent of a diamond (init_flow and
#      test_container both depend on session; #295), fails it, analysed against summaries;
#   5. the flag is what #242 changes: //utility/mc_test_utils:test_container (one sibling dependency) builds a
#      DartAnalyzerSummary with the flag and none without it;
#   6. //utility/mc_test_utils:session (four sibling dependencies, U-0015) builds a summary with the flag, none without;
#   7. (information, no verdict) session's own analysis mode: source, as every split library with a sibling
#      dependency (U-0016).
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT=""
[[ "${1:-}" == "--out" ]] && OUT="${2:?--out needs a file}"
LIB=utility/mc_test_utils/lib/session.dart
TST=feature/trivia/trivia_quiz/test/flow_scope_test.dart
DIA=utility/mc_test_utils/test/isolation_test.dart
T_DIA=//utility/mc_test_utils:isolation_test
T_LIB=//utility/mc_test_utils:session
T_TST=//feature/trivia/trivia_quiz:flow_scope_test
WORK="$(mktemp -d /tmp/mc-T-0097-splitseed.XXXXXX)"
CLONE="$WORK/src"
OB="/tmp/mc-ob-T-0097-engineer-splitseed-$$"
cleanup() {
  [[ -x "$CLONE/tool/bazelw" ]] && (cd "$CLONE" && tool/bazelw --output_base="$OB" shutdown >/dev/null 2>&1)
  chmod -R u+w "$WORK" "$OB" 2>/dev/null
  rm -rf "$WORK" "$OB"
}
trap cleanup EXIT
git clone -q --no-hardlinks --no-checkout "$REPO" "$CLONE" && git -C "$CLONE" checkout -q --detach "$(git -C "$REPO" rev-parse HEAD)" || exit 1
commit="$(git -C "$CLONE" rev-parse --short HEAD)"
n=0
lint() {  # lint <extra flag or ""> <targets...>
  local extra="$1"; shift
  n=$((n+1))
  (cd "$CLONE" && tool/bazelw --output_base="$OB" build --lockfile_mode=error --disk_cache= --symlink_prefix=/ \
    --config=lint --keep_going ${extra:+"$extra"} "--execution_log_json_file=$WORK/exec-$n.json" --noexecution_log_sort \
    "$@" > "$WORK/last.log" 2>&1)
}
mode() {  # mode <label>: "summaries" or "source" for that target's DartAnalyze in the last build, or "not run"
  python3 -I -B - "$WORK/exec-$n.json" "$1" <<'PY'
import json, sys
dec, buf, i, out = json.JSONDecoder(), open(sys.argv[1]).read(), 0, "not run"
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    if o.get("mnemonic") == "DartAnalyze" and o.get("targetLabel") == sys.argv[2]:
        ins = [x["path"] for x in o.get("inputs", [])]
        fw = sum(1 for p in ins if "pub_deps__flutter/" in p and p.endswith(".dart"))
        sums = sum(1 for p in ins if p.endswith(".sum"))
        out = "source (%d Flutter framework files staged, %d summaries)" % (fw, sums) if fw else \
              "summaries (%d summaries, no framework source)" % sums
print(out)
PY
}
rows=()
fail=0
row() {  # row <name> <ok: 0|1> <detail>
  local v=PASS
  [[ $2 != 0 ]] && { v=FAIL; fail=1; }
  rows+=("| $1 | $3 | $v |")
}
restore() { git -C "$CLONE" checkout -q -- "$LIB" "$TST" "$DIA"; }

lint "" "$T_LIB" "$T_TST"; rc=$?; m="$(mode "$T_TST")"; m_lib="$(mode "$T_LIB")"
row "1. clean: the split library and the test pass, the test against summaries" \
  "$([[ $rc == 0 && $m == summaries* ]] && echo 0 || echo 1)" "exit $rc; test: $m"

printf '\nvoid mcSeedSplit() {\n  mcSeedUndefinedInSplitLibrary();\n}\n' >> "$CLONE/$LIB"
lint "" "$T_LIB"; rc=$?
row "2. an undefined function in the split library fails it" \
  "$([[ $rc != 0 ]] && grep -q 'undefined_function' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc"
restore

printf '\nvoid mcSeedDependent() {\n  McTestSession.current.mcSeedNoSuchMember();\n}\n' >> "$CLONE/$TST"
lint "" "$T_TST"; rc=$?; m="$(mode "$T_TST")"
row "3. an unknown member of a split library's class, used in the dependent, fails it (flag on)" \
  "$([[ $rc != 0 ]] && grep -q 'undefined_method' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc; $m"
lint "--@rules_dart//dart:analyzer_split_summaries=false" "$T_TST"; rc=$?; m="$(mode "$T_TST")"
row "4. flag off: the same seed fails" \
  "$([[ $rc != 0 ]] && grep -q 'undefined_method' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc; $m"
restore
printf '\nvoid mcSeedDiamond() {\n  McTestSession.current.mcSeedNoSuchMember();\n}\n' >> "$CLONE/$DIA"
lint "" "$T_DIA"; rc=$?; m="$(mode "$T_DIA")"
row "4b. the same seed in a dependent of a diamond (isolation_test: init_flow and test_container both on session) fails it" \
  "$([[ $rc != 0 && $m == summaries* ]] && grep -q 'undefined_method' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc; $m"
restore
summaries() {  # summaries <flag value> <label>: DartAnalyzerSummary actions of that target under --config=lint
  (cd "$CLONE" && tool/bazelw --output_base="$OB" aquery --lockfile_mode=error --config=lint \
    "--@rules_dart//dart:analyzer_split_summaries=$1" --output=text "mnemonic(\"DartAnalyzerSummary\", $2)" 2>/dev/null \
    | grep -c '^action ')
}
on=$(summaries true //utility/mc_test_utils:test_container); off=$(summaries false //utility/mc_test_utils:test_container)
row "5. #242's case: test_container (one sibling dependency) is summarized with the flag, not without" \
  "$([[ $on -ge 1 && $off == 0 ]] && echo 0 || echo 1)" "summary actions: flag on $on, off $off"
on=$(summaries true //utility/mc_test_utils:session); off=$(summaries false //utility/mc_test_utils:session)
row "6. U-0015's case: session (four sibling dependencies) is summarized with the flag, not without" \
  "$([[ $on -ge 1 && $off == 0 ]] && echo 0 || echo 1)" "summary actions: flag on $on, off $off"
rows+=("| 7. (information) session's own analysis, a split library with sibling dependencies (U-0016) | $m_lib | INFO |")

report=("# T-0097 step 3: split-package summaries keep finding errors" ""
  "Clone of HEAD \`$commit\`, own output base, no disk cache; \`$T_LIB\` (a split library) and \`$T_TST\` (a dependent of four split libraries)." ""
  "| Step | Detail | Verdict |" "|---|---|---|" "${rows[@]}" ""
  "RESULT: $([[ $fail == 0 ]] && echo PASS || echo FAIL)")
printf '%s\n' "${report[@]}"
[[ -n "$OUT" ]] && printf '%s\n' "${report[@]}" > "$OUT"
exit $fail
