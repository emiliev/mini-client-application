#!/bin/bash
# tool/test/ci_infra_test.sh: T-0081 tests that need no Bazel and no network.
#   1. tool/gen.sh --check removes its temporary directory on a normal exit, a failure, SIGTERM and SIGINT
#      (a fake `dart` makes an mc-gen-check-* directory inside TMPDIR and exits or hangs);
#   2. tool/checks/tl_merge_gates.sh fails fast, naming the shortfall, when the volume has too little free space;
#   3. tool/ci/ci.sh in affected mode, with a stub `bazelw` and a stub selector in a throwaway repository: the
#      gate names say what ran, a missing merge base is loud (log, GitHub annotation, job summary) and runs the
#      full scope, nothing selected passes, the target list reaches Bazel, a graph change runs `//...`, and
#      without --affected nothing changes.
#   tool/test/ci_infra_test.sh
set -uo pipefail
# Every case sets what it depends on and nothing leaks in: CI exports MC_CI_AFFECTED=1 and GITHUB_ACTIONS for the
# whole job, which made two "without --affected" cases run in affected mode on GitHub (run 48573401644).
# Gate 16 runs this file twice, once with those exported and once under `env -i`; both must pass.
unset MC_CI_AFFECTED MC_CI_BASE MC_BAZEL_STARTUP MC_CI_CACHE_DIR MC_CI_LOG_DIR MC_BAZELISK MC_DART \
  GITHUB_ACTIONS GITHUB_STEP_SUMMARY GITHUB_EVENT_NAME GITHUB_REF GITHUB_REF_NAME GITHUB_OUTPUT GITHUB_ENV \
  MC_TL_MIN_FREE_GB MC_TL_PREFLIGHT_ONLY MC_TL_OUTPUT_BASE MC_TL_GEN_SINCE STUB_SEL STUB_LOG
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
W="$(mktemp -d /tmp/mc-T-0081-infra.XXXXXX)"
trap 'chmod -R u+w "$W" 2>/dev/null; rm -rf "$W"' EXIT
pass=0; fail=0
ok()  { echo "PASS $1"; pass=$((pass+1)); }
bad() { echo "FAIL $1${2:+: $2}"; fail=$((fail+1)); }
check() { if [[ "$2" == 0 ]]; then ok "$1"; else bad "$1" "${3:-}"; fi; }

# ---- 1. gen.sh cleans up -------------------------------------------------------------------------------
G="$W/gen"
mkdir -p "$G/tool" "$W/tmp"
cp "$REPO/tool/gen.sh" "$G/tool/gen.sh"
for d in . tool/build_runner_overlay tool/build_runner_overlay/injectable tool/gen; do
  mkdir -p "$G/$d/.dart_tool"; echo '{}' > "$G/$d/.dart_tool/package_config.json"
done
cat > "$W/fakedart" <<'EOF'
#!/bin/bash
d="$(mktemp -d "$TMPDIR/mc-gen-check-XXXXXX")"; echo x > "$d/f"; echo "$d" > "$FAKE_RECORD"
case "$FAKE_MODE" in ok) exit 0 ;; fail) exit 1 ;; hang) exec sleep 60 ;; esac
EOF
chmod +x "$W/fakedart"
leftovers() { find "$W/tmp" -maxdepth 1 -name 'mc-gen-check*' | wc -l | tr -d ' '; }
rungen() {  # rungen <mode> -> exit code of gen.sh --check --all
  rm -f "$W/record"
  TMPDIR="$W/tmp" MC_DART="$W/fakedart" FAKE_MODE="$1" FAKE_RECORD="$W/record" "$G/tool/gen.sh" --check --all >/dev/null 2>&1
}
rungen ok; rc=$?
check "T-0081 gen.sh --check: exit 0 passes through" "$([[ $rc == 0 ]] && echo 0 || echo 1)" "exit $rc"
check "T-0081 gen.sh --check: the child made a directory (the fake works)" "$([[ -s "$W/record" ]] && echo 0 || echo 1)"
check "T-0081 gen.sh --check: no temporary directory left after a normal exit" "$([[ $(leftovers) == 0 ]] && echo 0 || echo 1)" "$(leftovers) left"
rungen fail; rc=$?
check "T-0081 gen.sh --check: exit 1 passes through and nothing is left" "$([[ $rc == 1 && $(leftovers) == 0 ]] && echo 0 || echo 1)" "exit $rc, $(leftovers) left"

for sig in TERM INT; do
  rm -f "$W/record"
  rc=$(TMPDIR="$W/tmp" MC_DART="$W/fakedart" FAKE_MODE=hang FAKE_RECORD="$W/record" SIG="$sig" GEN="$G/tool/gen.sh" \
    python3 -I - <<'EOF'
import os, signal, subprocess, sys, time
p = subprocess.Popen([os.environ["GEN"], "--check", "--all"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
for _ in range(100):
    if os.path.exists(os.environ["FAKE_RECORD"]) and os.path.getsize(os.environ["FAKE_RECORD"]):
        break
    time.sleep(0.1)
time.sleep(0.3)
p.send_signal(getattr(signal, "SIG" + os.environ["SIG"]))
try:
    print(p.wait(timeout=20))
except subprocess.TimeoutExpired:
    p.kill()
    print("timeout")
EOF
  )
  check "T-0081 gen.sh --check: SIG$sig removes the temporary directory" "$([[ $(leftovers) == 0 && -s "$W/record" ]] && echo 0 || echo 1)" "exit $rc, $(leftovers) left"
  check "T-0081 gen.sh --check: SIG$sig ends the run quickly (not after the child)" "$([[ "$rc" != timeout ]] && echo 0 || echo 1)" "got $rc"
done

# ---- 2. tl_merge_gates preflight -----------------------------------------------------------------------
MC_TL_PREFLIGHT_ONLY=1 MC_TL_MIN_FREE_GB=100000000 "$REPO/tool/checks/tl_merge_gates.sh" "$W/tl1" > "$W/tl1.out" 2>&1; rc=$?
check "T-0081 tl_merge_gates: too little free space exits 2 with the message" \
  "$([[ $rc == 2 ]] && grep -q 'only .* GB free' "$W/tl1.out" && grep -q 'nothing was run' "$W/tl1.out" && echo 0 || echo 1)" "exit $rc: $(head -c 200 "$W/tl1.out")"
MC_TL_PREFLIGHT_ONLY=1 MC_TL_MIN_FREE_GB=0 "$REPO/tool/checks/tl_merge_gates.sh" "$W/tl2" > "$W/tl2.out" 2>&1; rc=$?
check "T-0081 tl_merge_gates: enough free space passes the preflight" "$([[ $rc == 0 ]] && grep -q 'preflight ok' "$W/tl2.out" && echo 0 || echo 1)" "exit $rc"

# ---- 3. ci.sh affected mode with stubs -----------------------------------------------------------------
C="$W/ci"
mkdir -p "$C/tool/ci"
cp "$REPO/tool/ci/ci.sh" "$C/tool/ci/ci.sh"
printf '#!/bin/bash\necho "STUB bazelw $*"\n' > "$C/tool/bazelw"
printf '#!/bin/bash\ncat "$STUB_SEL"\n' > "$C/tool/ci/affected_tests.sh"
chmod +x "$C/tool/bazelw" "$C/tool/ci/affected_tests.sh" "$C/tool/ci/ci.sh"
g() { git -C "$C" -c user.name=t -c user.email=t@example.com "$@"; }
g init -q -b main && g add -A && g commit -q -m base
runci() {  # runci <name> <STUB_SEL file> <ci.sh args...>: log in $W/<name>.log, summary in $W/<name>.sum
  local n="$1" sel="$2"; shift 2
  : > "$W/$n.sum"
  STUB_SEL="$sel" MC_CI_LOG_DIR="$W/logs-$n" GITHUB_ACTIONS=true GITHUB_STEP_SUMMARY="$W/$n.sum" \
    "$C/tool/ci/ci.sh" "$@" > "$W/$n.log" 2>&1
}
: > "$W/sel-empty"; printf '//a:x_test\n//b:y_test\n' > "$W/sel-two"; printf '//...\n' > "$W/sel-all"

runci nobase "$W/sel-empty" --only 2 --affected; rc=$?
check "T-0081 ci.sh: no merge base runs //... and passes" "$([[ $rc == 0 ]] && grep -q 'STUB bazelw test --config=ci //\.\.\.' "$W/nobase.log" && echo 0 || echo 1)" "exit $rc"
check "T-0081 ci.sh: no merge base is a GitHub warning annotation" "$(grep -q '^::warning title=Affected mode inactive' "$W/nobase.log" && echo 0 || echo 1)"
check "T-0081 ci.sh: no merge base is written into the job summary" "$(grep -q 'Warning:.*no merge base' "$W/nobase.sum" && echo 0 || echo 1)"
check "T-0081 ci.sh: the gate name says no merge base" "$(grep -q '| bazel test //... (affected mode: no merge base) | PASS' "$W/nobase.sum" && echo 0 || echo 1)"

g update-ref refs/remotes/origin/main HEAD
runci none "$W/sel-empty" --only 2 --affected; rc=$?
check "T-0081 ci.sh: nothing selected passes without running Bazel and says so" "$([[ $rc == 0 ]] && grep -q 'nothing to run (PASS)' "$W/none.log" && ! grep -q 'STUB bazelw test' "$W/none.log" && echo 0 || echo 1)" "exit $rc"
check "T-0081 ci.sh: the gate name says nothing was selected" "$(grep -q '| bazel test (affected: nothing selected) | PASS' "$W/none.sum" && echo 0 || echo 1)"
runci none10 "$W/sel-empty" --only 10 --affected; rc=$?
check "T-0081 ci.sh: gate 10 is skipped when the app closure is unchanged" "$([[ $rc == 0 ]] && ! grep -q 'STUB bazelw build' "$W/none10.log" && grep -q 'sim app build (skipped: app closure unchanged)' "$W/none10.sum" && echo 0 || echo 1)" "exit $rc"
runci none3 "$W/sel-empty" --only 3 --affected; rc=$?
check "T-0081 ci.sh: gate 3 lints nothing when nothing is selected" "$([[ $rc == 0 ]] && ! grep -q 'STUB bazelw build' "$W/none3.log" && grep -q 'bazel build lint (affected: nothing selected)' "$W/none3.sum" && echo 0 || echo 1)" "exit $rc"
runci two "$W/sel-two" --only 2 --affected; rc=$?
check "T-0081 ci.sh: the target list reaches Bazel as a pattern file" "$([[ $rc == 0 ]] && grep -q 'STUB bazelw test --config=ci --target_pattern_file=.*targets-tests-2.txt' "$W/two.log" && [[ "$(cat "$W/logs-two/targets-tests-2.txt")" == "$(cat "$W/sel-two")" ]] && echo 0 || echo 1)" "exit $rc"
check "T-0081 ci.sh: the gate name carries the target count" "$(grep -q '| bazel test (affected: 2 targets) | PASS' "$W/two.sum" && echo 0 || echo 1)"
runci two10 "$W/sel-two" --only 10 --affected; rc=$?
check "T-0081 ci.sh: gate 10 builds when the app closure changed" "$([[ $rc == 0 ]] && grep -q 'STUB bazelw build --config=ci --config=sim //app/mini_client:mini_client_ios' "$W/two10.log" && echo 0 || echo 1)" "exit $rc"
runci all "$W/sel-all" --only 2 --affected; rc=$?
check "T-0081 ci.sh: a graph change runs //... and the name says so" "$([[ $rc == 0 ]] && grep -q 'STUB bazelw test --config=ci //\.\.\.' "$W/all.log" && grep -q '| bazel test //... (affected: graph change) | PASS' "$W/all.sum" && echo 0 || echo 1)" "exit $rc"
runci plain "$W/sel-empty" --only 2; rc=$?
check "T-0081 ci.sh: without --affected gate 2 runs //... under its plain name" "$([[ $rc == 0 ]] && grep -q 'STUB bazelw test --config=ci //\.\.\.' "$W/plain.log" && grep -q '| bazel test //... | PASS' "$W/plain.sum" && echo 0 || echo 1)" "exit $rc"
runci plain10 "$W/sel-empty" --only 10; rc=$?
check "T-0081 ci.sh: without --affected gate 10 always builds" "$([[ $rc == 0 ]] && grep -q 'STUB bazelw build --config=ci --config=sim' "$W/plain10.log" && echo 0 || echo 1)" "exit $rc"
MC_CI_AFFECTED=1 runci envmode "$W/sel-empty" --only 2; rc=$?
check "T-0081 ci.sh: MC_CI_AFFECTED=1 is the same as --affected" "$([[ $rc == 0 ]] && grep -q 'nothing to run (PASS)' "$W/envmode.log" && echo 0 || echo 1)" "exit $rc"

# ---- 3b. T-0097: gate 3 and the TL lint step build `lint` (the checks plus everything); `analyze` is the checks only
runci plain3 "$W/sel-empty" --only 3; rc=$?
check "T-0097-S2 ci.sh: gate 3 without --affected builds --config=lint //..." \
  "$([[ $rc == 0 ]] && grep -q 'STUB bazelw build --config=ci --config=lint //\.\.\.' "$W/plain3.log" && echo 0 || echo 1)" "exit $rc"
runci two3 "$W/sel-two" --only 3 --affected; rc=$?
check "T-0097-S2 ci.sh: gate 3 in affected mode builds --config=lint over the target list" \
  "$([[ $rc == 0 ]] && grep -q 'STUB bazelw build --config=ci --config=lint --target_pattern_file=' "$W/two3.log" && echo 0 || echo 1)" "exit $rc"
check "T-0097-S2 tl_merge_gates: the lint step builds --config=lint //..." \
  "$(grep -q '^run lint .* build --lockfile_mode=error --config=lint //\.\.\.$' "$REPO/tool/checks/tl_merge_gates.sh" && echo 0 || echo 1)"
rc_lines="$(grep -E '^(build|test|common):(lint|analyze) ' "$REPO/.bazelrc")"
check "T-0097-S2 .bazelrc: lint adds the two check groups to default (its meaning before T-0097)" \
  "$(grep -qx 'build:lint *--output_groups=+dart_analyze,+dart_format' <<< "$rc_lines" && echo 0 || echo 1)" "$rc_lines"
check "T-0097-S2 .bazelrc: analyze asks for the two check groups only (no + : default is not built)" \
  "$(grep -qx 'build:analyze *--output_groups=dart_analyze,dart_format' <<< "$rc_lines" && echo 0 || echo 1)" "$rc_lines"
n_aspect="$(grep -cE '^[a-z]+(:[a-z_0-9]+)? .*--aspects=@rules_dart//dart:analyze.bzl%dart_analyze' "$REPO/.bazelrc")"
check "T-0097-S2 .bazelrc: the aspect is attached under lint and analyze and nowhere else" \
  "$([[ $n_aspect == 2 ]] && grep -qE '^build:lint +--aspects=' "$REPO/.bazelrc" && grep -qE '^build:analyze +--aspects=' "$REPO/.bazelrc" && echo 0 || echo 1)" "$n_aspect lines"

# ---- 4. the selector passes Bazel startup options as a list ---------------------------------------------
S="$W/sel"
mkdir -p "$S/tool/ci" "$S/tool/perf" "$S/a/lib"
cp "$REPO/tool/ci/affected_tests.sh" "$S/tool/ci/"; cp "$REPO/tool/perf/affected.py" "$S/tool/perf/"
printf '#!/bin/bash\necho "$*" >> "$STUB_LOG"\necho //a:t_test\n' > "$S/tool/bazelw"
chmod +x "$S/tool/bazelw" "$S/tool/ci/affected_tests.sh"
: > "$S/a/BUILD.bazel"; echo 'int x = 1;' > "$S/a/lib/x.dart"
s() { git -C "$S" -c user.name=t -c user.email=t@example.com "$@"; }
s init -q -b main && s add -A && s commit -q -m base && s update-ref refs/remotes/origin/main HEAD
echo 'int x = 2;' > "$S/a/lib/x.dart"; s commit -qam change
sel() { STUB_LOG="$W/stub.log" MC_BAZEL_STARTUP="$1" "$S/tool/ci/affected_tests.sh" origin/main "${@:2}"; }
: > "$W/stub.log"; out="$(sel "--output_base=/tmp/ob --host_jvm_args=-Xmx4g" --query-arg --repository_cache=/c)"
check "T-0081 selector: two startup options and a query option reach one Bazel invocation, in order" \
  "$(grep -q '^--output_base=/tmp/ob --host_jvm_args=-Xmx4g query --lockfile_mode=error --repository_cache=/c ' "$W/stub.log" && [[ "$out" == //a:t_test ]] && echo 0 || echo 1)" "$(cat "$W/stub.log")"
: > "$W/stub.log"; sel "--host_jvm_args=-Xmx4g --output_base=/tmp/ob" >/dev/null; rc=$?
check "T-0081 selector: a startup option before --output_base is not mistaken for a flag of the selector" \
  "$([[ $rc == 0 ]] && grep -q '^--host_jvm_args=-Xmx4g --output_base=/tmp/ob query ' "$W/stub.log" && echo 0 || echo 1)" "exit $rc"
: > "$W/stub.log"; sel "" --kind all >/dev/null
check "T-0081 selector: --kind all asks for rule targets and leaves out manual ones" \
  "$(grep -q "kind('.\* rule', rdeps(//..., set(//a:lib/x.dart))) except attr(tags, '.bmanual.b', //...)" "$W/stub.log" && echo 0 || echo 1)" "$(cat "$W/stub.log")"
: > "$W/stub.log"; sel "" --kind app >/dev/null
check "T-0081 selector: --kind app looks only inside the app target's closure" \
  "$(grep -q 'rdeps(//app/mini_client:mini_client_ios, set(//a:lib/x.dart))' "$W/stub.log" && echo 0 || echo 1)" "$(cat "$W/stub.log")"
: > "$W/stub.log"; sel "" >/dev/null
check "T-0081-AC5 selector: manual tests are excluded from the tests query" \
  "$(grep -q "tests(rdeps(//..., set(//a:lib/x.dart))) except attr(tags, '.bmanual.b', //...)" "$W/stub.log" && echo 0 || echo 1)" "$(cat "$W/stub.log")"

echo; echo "ci_infra_test: $pass passed, $fail failed"
[[ $fail == 0 ]]
