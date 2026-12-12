#!/bin/bash
# T-0097: `--config=lint` is the checks plus everything the targets build (gate 3, the merge gate),
# `--config=analyze` the checks only (tool/analyze.sh); both, and `bazel test --config=lint`, still fail on a
# seeded analyzer error; `bazel test --config=lint` still runs the tests; tool/analyze.sh checks a journey of the
# e2e suite (a manual target only a dart_analysis_test reaches).
#
#   tool/checks/T-0097-S2_lint_configs.sh [--out FILE]
#
# On a private clone of HEAD (never the checkout), own output base, no disk cache, package
# //utility/mc_formatters (a library and its test):
#   1. build --config=analyze, clean tree: passes and executes no first-party DartKernel / DartKernelLink spawn;
#   2. build --config=lint, clean tree: passes and executes DartKernel spawns (the library compiled);
#   3. test --config=lint, clean tree: passes and the test ran (its test.xml exists);
#   4-6. the same three with `mcSeed() => 1;` (always_declare_return_types) in lib/: each fails;
#   7. test --config=lint with the seed in test/: fails;
#   8. tool/analyze.sh //utility/mc_formatters/... with the seed in lib/: exits 1 and prints the diagnostic line;
#   9. tool/analyze.sh --base HEAD with the seed in an e2e journey (app/mini_client/integration_test): exits 1
#      and prints it (the journey is analysed only through //app/mini_client:e2e_sources_analysis_test).
# The clone, the output base and the server are removed whatever happens.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT=""
[[ "${1:-}" == "--out" ]] && OUT="${2:?--out needs a file}"
PKG=utility/mc_formatters
LIB="$PKG/lib/src/money.dart"
TST="$PKG/test/formatters_test.dart"
WORK="$(mktemp -d /tmp/mc-T-0097-lintcfg.XXXXXX)"
CLONE="$WORK/src"
OB="/tmp/mc-ob-T-0097-engineer-lintcfg-$$"
cleanup() {
  [[ -x "$CLONE/tool/bazelw" ]] && (cd "$CLONE" && tool/bazelw --output_base="$OB" shutdown >/dev/null 2>&1)
  chmod -R u+w "$WORK" "$OB" 2>/dev/null
  rm -rf "$WORK" "$OB"
}
trap cleanup EXIT
git clone -q --no-hardlinks --no-checkout "$REPO" "$CLONE" && git -C "$CLONE" checkout -q --detach "$(git -C "$REPO" rev-parse HEAD)" || exit 1
commit="$(git -C "$CLONE" rev-parse --short HEAD)"
n=0
bz() {  # bz <command> <config> -> exit code; exec log in $WORK/exec-<n>.json
  n=$((n+1))
  (cd "$CLONE" && tool/bazelw --output_base="$OB" "$1" --lockfile_mode=error --disk_cache= --symlink_prefix=/ \
    "--config=$2" "--execution_log_json_file=$WORK/exec-$n.json" --noexecution_log_sort "//$PKG/..." \
    >"$WORK/last.log" 2>&1)
}
spawns() {  # spawns <mnemonic>: executed first-party spawns of that mnemonic in the last build
  python3 -I - "$WORK/exec-$n.json" "$1" <<'PY'
import json, sys
dec, buf, i, k = json.JSONDecoder(), open(sys.argv[1]).read(), 0, 0
while True:
    while i < len(buf) and buf[i].isspace(): i += 1
    if i >= len(buf): break
    o, i = dec.raw_decode(buf, i)
    # First-party targets only: the rules build their own tools (the analyzer, the compile wrapper) as
    # kernels too, under external labels, whichever output groups are asked for.
    if o.get("mnemonic") == sys.argv[2] and not o.get("cacheHit") and o.get("targetLabel", "").startswith("//"): k += 1
print(k)
PY
}
restore() { git -C "$CLONE" checkout -q -- "$LIB" "$TST"; }
rows=()
fail=0
row() {  # row <name> <ok: 0|1> <detail>
  local v=PASS
  [[ $2 != 0 ]] && { v=FAIL; fail=1; }
  rows+=("| $1 | $3 | $v |")
}

bz build analyze; rc=$?; k=$(spawns DartKernel); l=$(spawns DartKernelLink)
row "1. build --config=analyze, clean: passes, no kernel compiled" "$([[ $rc == 0 && $k == 0 && $l == 0 ]] && echo 0 || echo 1)" "exit $rc; DartKernel $k, DartKernelLink $l"
bz build lint; rc=$?; k=$(spawns DartKernel)
row "2. build --config=lint, clean: passes, kernels compiled" "$([[ $rc == 0 && $k -gt 0 ]] && echo 0 || echo 1)" "exit $rc; DartKernel $k"
bz test lint; rc=$?
t=$(find -L "$OB/execroot/_main/bazel-out" -path "*testlogs/$PKG/formatters_test/test.xml" 2>/dev/null | head -1)
row "3. test --config=lint, clean: passes and the test ran" "$([[ $rc == 0 && -n "$t" ]] && echo 0 || echo 1)" "exit $rc; test.xml ${t:+found}"

printf '\nmcSeed() => 1;\n' >> "$CLONE/$LIB"
bz build analyze; rc=$?
row "4. build --config=analyze, analyzer seed in lib/: fails" "$([[ $rc != 0 ]] && grep -q always_declare_return_types "$WORK/last.log" && echo 0 || echo 1)" "exit $rc"
bz build lint; rc=$?
row "5. build --config=lint, analyzer seed in lib/: fails" "$([[ $rc != 0 ]] && grep -q always_declare_return_types "$WORK/last.log" && echo 0 || echo 1)" "exit $rc"
bz test lint; rc=$?
row "6. test --config=lint, analyzer seed in lib/: fails" "$([[ $rc != 0 ]] && grep -q always_declare_return_types "$WORK/last.log" && echo 0 || echo 1)" "exit $rc"
(cd "$CLONE" && MC_BAZEL_STARTUP="--output_base=$OB" tool/analyze.sh "//$PKG/..." -- --lockfile_mode=error --disk_cache= --symlink_prefix=/ \
  >"$WORK/analyze.log" 2>&1); rc=$?
row "8. tool/analyze.sh //$PKG/..., analyzer seed in lib/: exits 1 and prints the diagnostic" "$([[ $rc == 1 ]] && grep -q "^$LIB:[0-9]*:[0-9]*  info  always_declare_return_types " "$WORK/analyze.log" && echo 0 || echo 1)" "exit $rc"
restore
printf '\nmcSeed() => 1;\n' >> "$CLONE/$TST"
bz test lint; rc=$?
row "7. test --config=lint, analyzer seed in test/: fails" "$([[ $rc != 0 ]] && grep -q always_declare_return_types "$WORK/last.log" && echo 0 || echo 1)" "exit $rc"
restore
JOURNEY=app/mini_client/integration_test/characters_journey_test.dart
printf '\nmcSeed() => 1;\n' >> "$CLONE/$JOURNEY"
(cd "$CLONE" && MC_BAZEL_STARTUP="--output_base=$OB" tool/analyze.sh --base HEAD -- --lockfile_mode=error --disk_cache= --symlink_prefix=/ \
  >"$WORK/analyze-e2e.log" 2>&1); rc=$?
row "9. tool/analyze.sh --base HEAD, analyzer seed in an e2e journey: exits 1 and prints it" "$([[ $rc == 1 ]] && grep -q "^$JOURNEY:[0-9]*:[0-9]*  info  always_declare_return_types " "$WORK/analyze-e2e.log" && echo 0 || echo 1)" "exit $rc; $(grep -m1 'Analyzing' "$WORK/analyze-e2e.log")"
git -C "$CLONE" checkout -q -- "$JOURNEY"

report=("# T-0097: the lint and analyze configs" ""
  "Clone of HEAD \`$commit\`, package \`//$PKG/...\`, own output base, no disk cache; seed \`mcSeed() => 1;\`." ""
  "| Step | Detail | Verdict |" "|---|---|---|" "${rows[@]}" ""
  "RESULT: $([[ $fail == 0 ]] && echo PASS || echo FAIL)")
printf '%s\n' "${report[@]}"
[[ -n "$OUT" ]] && printf '%s\n' "${report[@]}" > "$OUT"
exit $fail
