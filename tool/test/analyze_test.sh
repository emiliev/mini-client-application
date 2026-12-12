#!/bin/bash
# tool/test/analyze_test.sh: T-0097, tool/analyze.sh with a stub `bazelw`, a stub selector and a stub `flutter`
# in a throwaway tree (no Bazel, no network): what it asks Bazel for (the checks-only config, the selected
# targets plus the manual targets their dart_analysis_tests check), how it trims the output, its exit codes,
# --all, explicit patterns, --base, --stock, argument pass-through and its temporary directory.
#   tool/test/analyze_test.sh
set -uo pipefail
unset MC_BAZEL_STARTUP MC_FLUTTER STUB_SEL STUB_OUT STUB_RC STUB_LOG STUB_QUERY STUB_SEL_RC
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
W="$(mktemp -d /tmp/mc-T-0097-analyze.XXXXXX)"
trap 'chmod -R u+w "$W" 2>/dev/null; rm -rf "$W"' EXIT
pass=0; fail=0
check() { if [[ "$2" == 0 ]]; then echo "PASS $1"; pass=$((pass+1)); else echo "FAIL $1${3:+: $3}"; fail=$((fail+1)); fi; }

R="$W/r"
mkdir -p "$R/tool/ci" "$W/tmp"
cp "$REPO/tool/analyze.sh" "$R/tool/analyze.sh"
cat > "$R/tool/bazelw" <<'EOF'
#!/bin/bash
echo "$*" >> "$STUB_LOG"
for a in "$@"; do
  case "$a" in
    query) printf '%s\n' "${@: -1}" >> "$STUB_LOG.query"; cat "${STUB_QUERY:-/dev/null}"; exit 0 ;;
    --target_pattern_file=*) cp "${a#*=}" "$STUB_LOG.targets" ;;
  esac
done
cat "$STUB_OUT"
exit "${STUB_RC:-0}"
EOF
printf '#!/bin/bash\necho "$*" >> "$STUB_LOG.sel"\ncat "$STUB_SEL"\nexit "${STUB_SEL_RC:-0}"\n' > "$R/tool/ci/affected_tests.sh"
printf '#!/bin/bash\necho "flutter $*" >> "$STUB_LOG"\necho "No issues found!"\nexit 0\n' > "$W/flutter"
chmod +x "$R/tool/analyze.sh" "$R/tool/bazelw" "$R/tool/ci/affected_tests.sh" "$W/flutter"

cat > "$W/out-diag" <<'EOF'
INFO: Analyzed 12 targets (0 packages loaded, 0 targets configured).
ERROR: /src/utility/u/BUILD.bazel:3:13: Analyzing Dart sources of //utility/u:u against summaries failed: (Exit 1)

  error - utility/u/lib/a.dart:9:3 - The function 'x' isn't defined. Try importing it. - undefined_function
   info - utility/u/lib/a.dart:2:1 - Missing return type. Try - adding one. - always_declare_return_types

2 issues found.
ERROR: /src/utility/u/BUILD.bazel:9:10: Analyzing Dart sources of //utility/u:u_test against summaries failed: (Exit 1)
  error - utility/u/lib/a.dart:9:3 - The function 'x' isn't defined. Try importing it. - undefined_function
warning - utility/u/test/t_test.dart:4:9 - The value of the local variable 'v' isn't used. - unused_local_variable
ERROR: /src/utility/u/BUILD.bazel:9:10: Checking Dart formatting of //utility/u:u_test failed: (Exit 1)
Changed bazel-out/darwin_arm64-fastbuild/bin/utility/u/u_test.format/src/utility/u/test/t_test.dart
ERROR: /src/utility/v/BUILD.bazel:3:10: Checking Dart formatting of //utility/v:v failed: (Exit 1)
Changed utility/v/lib/src/money.dart
Changed utility/w/lib/src/money.dart
ERROR: Build did NOT complete successfully
EOF
printf 'INFO: Analyzed 3 targets.\nINFO: Build completed successfully, 4 total actions\n' > "$W/out-clean"
printf 'ERROR: /src/a/BUILD.bazel:1:1: no such package\nERROR: Build did NOT complete successfully\n' > "$W/out-broken"
cat > "$W/out-mixed" <<'EOF'
ERROR: /src/a/BUILD.bazel:4:10: no such target '//a:gone': target 'gone' not declared in package 'a'
ERROR: /src/b/BUILD.bazel:3:13: Analyzing Dart sources of //b:b against summaries failed: (Exit 1)
   info - b/lib/b.dart:2:1 - Missing return type. - always_declare_return_types
ERROR: Build did NOT complete successfully
EOF
printf '//utility/u:u\n//utility/u:u_test\n' > "$W/sel-two"; : > "$W/sel-none"; echo '//...' > "$W/sel-all"
printf '//app/a:e2e_sources\n' > "$W/q-e2e"

run() {  # run <name> <sel> <out> <rc> <args...>
  local n="$1" sel="$2" out="$3" brc="$4"; shift 4
  : > "$W/$n.calls"
  (cd "$R" && TMPDIR="$W/tmp" STUB_SEL="$sel" STUB_OUT="$out" STUB_RC="$brc" STUB_LOG="$W/$n.calls" \
    MC_FLUTTER="$W/flutter" tool/analyze.sh "$@" > "$W/$n.out" 2> "$W/$n.err")
}
tmpdirs() { find "$W/tmp" -maxdepth 1 -name 'mc-analyze.*' | wc -l | tr -d ' '; }

run diag "$W/sel-two" "$W/out-diag" 1; rc=$?
check "T-0097-S2 analyze.sh: diagnostics exit 1" "$([[ $rc == 1 ]] && echo 0 || echo 1)" "exit $rc"
check "T-0097-S2 analyze.sh: asks Bazel for the checks-only build of the affected targets, keep going" \
  "$(grep -q '^build --config=analyze --keep_going --color=no --curses=no --target_pattern_file=' "$W/diag.calls" && diff -q "$W/diag.calls.targets" "$W/sel-two" >/dev/null && echo 0 || echo 1)" "$(cat "$W/diag.calls")"
check "T-0097-S2 analyze.sh: the selector is asked for every rule target since origin/main" \
  "$(grep -qx 'origin/main --kind all' "$W/diag.calls.sel" && echo 0 || echo 1)" "$(cat "$W/diag.calls.sel")"
check "T-0097-S2 analyze.sh: one sorted line per diagnostic, duplicates across targets dropped" \
  "$([[ "$(grep -c '  \(error\|warning\|info\)  ' "$W/diag.out")" == 3 ]] && [[ "$(sed -n 1p "$W/diag.out")" == "utility/u/lib/a.dart:2:1  info  always_declare_return_types  Missing return type. Try - adding one." ]] && sed -n 2p "$W/diag.out" | grep -q '^utility/u/lib/a.dart:9:3  error  undefined_function  ' && echo 0 || echo 1)" "$(cat "$W/diag.out")"
check "T-0097-S2 analyze.sh: a staged file the format check would change is named by its workspace path" \
  "$(grep -qx 'utility/u/test/t_test.dart  format  dart format would change this file' "$W/diag.out" && echo 0 || echo 1)"
check "T-0097-S2 analyze.sh: a workspace path under lib/src/ is kept whole, and two files of one basename stay two" \
  "$(grep -qx 'utility/v/lib/src/money.dart  format  dart format would change this file' "$W/diag.out" && grep -qx 'utility/w/lib/src/money.dart  format  dart format would change this file' "$W/diag.out" && echo 0 || echo 1)" "$(cat "$W/diag.out")"
check "T-0097-S2 analyze.sh: a one-line summary with the counts" \
  "$(tail -1 "$W/diag.out" | grep -q '^6 issue(s) in 2 affected target(s): 1 error(s), 1 warning(s), 1 info(s), 3 file(s) to format\.$' && echo 0 || echo 1)" "$(tail -1 "$W/diag.out")"
check "T-0097-S2 analyze.sh: Bazel's own lines are not printed when only checks failed, and no temporary directory is left" \
  "$(! grep -q '^ERROR:\|^INFO:\|incomplete' "$W/diag.out" && [[ $(tmpdirs) == 0 ]] && echo 0 || echo 1)" "$(tmpdirs) left"

run e2e "$W/sel-two" "$W/out-clean" 0; rc=$?
check "T-0097-S2 analyze.sh: the manual targets the selected dart_analysis_tests check are asked about" \
  "$(grep -q 'labels(targets, kind("dart_analysis_test rule", //utility/u:u + //utility/u:u_test))' "$W/e2e.calls.query" && echo 0 || echo 1)" "$(cat "$W/e2e.calls.query" 2>/dev/null)"
(cd "$R" && TMPDIR="$W/tmp" STUB_SEL="$W/sel-two" STUB_OUT="$W/out-clean" STUB_QUERY="$W/q-e2e" STUB_LOG="$W/e2e2.calls" \
  tool/analyze.sh > "$W/e2e2.out" 2>&1); rc=$?
check "T-0097-S2 analyze.sh: ... and added to the build's patterns (--config=analyze builds no test runfiles)" \
  "$([[ $rc == 0 ]] && grep -qx '//app/a:e2e_sources' "$W/e2e2.calls.targets" && grep -q 'and 1 target(s) a dart_analysis_test checks' "$W/e2e2.out" && echo 0 || echo 1)" "exit $rc: $(cat "$W/e2e2.out")"

run clean "$W/sel-two" "$W/out-clean" 0; rc=$?
check "T-0097-S2 analyze.sh: nothing found exits 0 and says so" "$([[ $rc == 0 ]] && grep -qx 'No issues found in 2 affected target(s).' "$W/clean.out" && echo 0 || echo 1)" "exit $rc"

run none "$W/sel-none" "$W/out-clean" 0; rc=$?
check "T-0097-S2 analyze.sh: nothing affected runs no Bazel and exits 0" "$([[ $rc == 0 && ! -s "$W/none.calls" ]] && grep -q 'nothing to analyze' "$W/none.out" && echo 0 || echo 1)" "exit $rc"

run graph "$W/sel-all" "$W/out-clean" 0; rc=$?
check "T-0097-S2 analyze.sh: a graph change analyzes //..." "$([[ $rc == 0 ]] && grep -qx '//\.\.\.' "$W/graph.calls.targets" && echo 0 || echo 1)" "$(cat "$W/graph.calls.targets")"

run allflag "$W/sel-two" "$W/out-clean" 0 --all -- --config=budget16 --jobs=4; rc=$?
check "T-0097-S2 analyze.sh: --all analyzes //... without the selector, and passes arguments through" \
  "$([[ $rc == 0 && ! -e "$W/allflag.calls.sel" ]] && grep -q '^build --config=analyze --keep_going --color=no --curses=no --config=budget16 --jobs=4 --target_pattern_file=' "$W/allflag.calls" && grep -qx '//\.\.\.' "$W/allflag.calls.targets" && echo 0 || echo 1)" "$(cat "$W/allflag.calls")"

run pats "$W/sel-two" "$W/out-clean" 0 //utility/mc_formatters/... //tool/x:y; rc=$?
check "T-0097-S2 analyze.sh: explicit target patterns are analysed as given, without the selector" \
  "$([[ $rc == 0 && ! -e "$W/pats.calls.sel" ]] && [[ "$(cat "$W/pats.calls.targets")" == $'//utility/mc_formatters/...\n//tool/x:y' ]] && grep -q 'in 2 pattern(s)' "$W/pats.out" && echo 0 || echo 1)" "$(cat "$W/pats.calls.targets")"

run base "$W/sel-two" "$W/out-clean" 0 --base my/branch; rc=$?
check "T-0097-S2 analyze.sh: --base names the ref of the merge base" "$(grep -qx 'my/branch --kind all' "$W/base.calls.sel" && echo 0 || echo 1)"

(cd "$R" && TMPDIR="$W/tmp" STUB_SEL="$W/sel-two" STUB_OUT="$W/out-clean" STUB_LOG="$W/startup.calls" \
  MC_BAZEL_STARTUP="--output_base=/tmp/x --host_jvm_args=-Xmx2g" tool/analyze.sh >/dev/null 2>&1)
check "T-0097-S2 analyze.sh: MC_BAZEL_STARTUP options come before the command" \
  "$(grep -q '^--output_base=/tmp/x --host_jvm_args=-Xmx2g build --config=analyze ' "$W/startup.calls" && echo 0 || echo 1)" "$(cat "$W/startup.calls")"

run broken "$W/sel-two" "$W/out-broken" 7; rc=$?
check "T-0097-S2 analyze.sh: a build failure without a diagnostic keeps Bazel's exit code, shows its ERROR lines, keeps the log" \
  "$([[ $rc == 7 ]] && grep -q '^ERROR: /src/a/BUILD.bazel:1:1: no such package' "$W/broken.out" && grep -q 'the full log is ' "$W/broken.out" && [[ $(tmpdirs) == 1 ]] && echo 0 || echo 1)" "exit $rc"
rm -rf "$W"/tmp/mc-analyze.*

run mixed "$W/sel-two" "$W/out-mixed" 1; rc=$?
check "T-0097-S2 analyze.sh: a diagnostic plus an unrelated build error: both printed, the analysis called incomplete, the log kept, exit 1" \
  "$([[ $rc == 1 ]] && grep -q '^b/lib/b.dart:2:1  info  always_declare_return_types' "$W/mixed.out" && grep -q "^ERROR: /src/a/BUILD.bazel:4:10: no such target" "$W/mixed.out" && grep -q 'The analysis is incomplete' "$W/mixed.out" && [[ $(tmpdirs) == 1 ]] && echo 0 || echo 1)" "exit $rc: $(cat "$W/mixed.out")"
rm -rf "$W"/tmp/mc-analyze.*

(cd "$R" && TMPDIR="$W/tmp" STUB_SEL="$W/sel-two" STUB_SEL_RC=3 STUB_OUT="$W/out-clean" STUB_LOG="$W/selfail.calls" \
  tool/analyze.sh > /dev/null 2>&1); rc=$?
check "T-0097-S2 analyze.sh: a failing selector exits 2 and leaves no temporary directory" "$([[ $rc == 2 && $(tmpdirs) == 0 ]] && echo 0 || echo 1)" "exit $rc, $(tmpdirs) left"

run stock "$W/sel-two" "$W/out-clean" 0 --stock; rc=$?
check "T-0097-S2 analyze.sh: --stock runs flutter analyze --no-pub at the root and no Bazel" \
  "$([[ $rc == 0 ]] && grep -qx 'flutter analyze --no-pub' "$W/stock.calls" && ! grep -q '^build' "$W/stock.calls" && echo 0 || echo 1)" "$(cat "$W/stock.calls")"

(cd "$R" && tool/analyze.sh --bogus >/dev/null 2>&1); rc=$?
check "T-0097-S2 analyze.sh: an unknown argument exits 2" "$([[ $rc == 2 ]] && echo 0 || echo 1)" "exit $rc"

echo; echo "analyze_test: $pass passed, $fail failed"
[[ $fail == 0 ]]
