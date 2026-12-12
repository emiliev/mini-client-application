#!/bin/bash
# T-0097 step 3: with rules patch ai_rules_dart/0001 and `--@rules_dart//dart:analyzer_split_summaries=true`
# (.bazelrc), the targets that reach the split test packages are analysed against summaries, and an analyzer
# error is still found both in a split library and in a dependent of several split libraries.
#
#   tool/checks/T-0097-S3_split_summaries_seeds.sh [--out FILE]
#
# On a private clone of HEAD, own output base, no disk cache:
#   1. clean: `build --config=lint` of //utility/mc_test_utils:session (a split library) and
#      //feature/trivia/trivia_quiz:flow_scope_test (it reaches session, backend_harness, init_flow,
#      test_container: four targets of the split package) passes, and the test's DartAnalyze runs against
#      summaries (it stages no Flutter framework source);
#   2. an undefined function in utility/mc_test_utils/lib/session.dart fails the session target;
#   3. a call of a member McTestSession does not have, in the test (resolved through session's summary),
#      fails the test target with undefined_method;
#   4. the same build without the flag (`--@rules_dart//dart:analyzer_split_summaries=false`) analyses the
#      test from source (the control: the flag is what changed it) and also fails on the seed of row 3.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT=""
[[ "${1:-}" == "--out" ]] && OUT="${2:?--out needs a file}"
LIB=utility/mc_test_utils/lib/session.dart
TST=feature/trivia/trivia_quiz/test/flow_scope_test.dart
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
restore() { git -C "$CLONE" checkout -q -- "$LIB" "$TST"; }

lint "" "$T_LIB" "$T_TST"; rc=$?; m="$(mode "$T_TST")"
row "1. clean: the split library and the test pass; the test is analysed against summaries" \
  "$([[ $rc == 0 && "$m" == summaries* ]] && echo 0 || echo 1)" "exit $rc; test: $m"

printf '\nvoid mcSeedSplit() {\n  mcSeedUndefinedInSplitLibrary();\n}\n' >> "$CLONE/$LIB"
lint "" "$T_LIB"; rc=$?
row "2. an undefined function in the split library fails it" \
  "$([[ $rc != 0 ]] && grep -q 'undefined_function' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc"
restore

printf '\nvoid mcSeedDependent() {\n  McTestSession.current.mcSeedNoSuchMember();\n}\n' >> "$CLONE/$TST"
lint "" "$T_TST"; rc=$?; m="$(mode "$T_TST")"
row "3. an unknown member of a split library's class, used in the dependent, fails it" \
  "$([[ $rc != 0 && "$m" == summaries* ]] && grep -q 'undefined_method' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc; $m"
lint "--@rules_dart//dart:analyzer_split_summaries=false" "$T_TST"; rc=$?; m="$(mode "$T_TST")"
row "4. control, flag off: the same seed fails, the test analysed from source" \
  "$([[ $rc != 0 && "$m" == source* ]] && grep -q 'undefined_method' "$WORK/last.log" && echo 0 || echo 1)" "exit $rc; $m"
restore

report=("# T-0097 step 3: split-package summaries keep finding errors" ""
  "Clone of HEAD \`$commit\`, own output base, no disk cache; \`$T_LIB\` (a split library) and \`$T_TST\` (a dependent of four split libraries)." ""
  "| Step | Detail | Verdict |" "|---|---|---|" "${rows[@]}" ""
  "RESULT: $([[ $fail == 0 ]] && echo PASS || echo FAIL)")
printf '%s\n' "${report[@]}"
[[ -n "$OUT" ]] && printf '%s\n' "${report[@]}" > "$OUT"
exit $fail
