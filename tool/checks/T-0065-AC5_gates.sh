#!/bin/bash
# T-0065-AC5: the gates for tool/mcgen and tool/gen, which Bazel does not build (F-0065:
# a standalone pub package with its own lockfile; an isolated Bazel hub
# would change MODULE.bazel.lock). Run this beside the usual merge gates.
#   1. `fvm dart pub get --offline` in tool/mcgen and tool/loc. This leaves
#      nested .dart_tool/package_config.json files on purpose: P-117.
#   2. the shared format gate passes with them there (P-117 fixed)
#   3. `fvm dart analyze` in tool/mcgen: no issues
#   4. `fvm dart test` in tool/mcgen: every test passes (T-0065-AC1..AC5), then the
#      `generators` tag again with --run-skipped: at least 5 ran, none skipped (T-0092)
#   5. pubspec.lock and MODULE.bazel.lock equal origin/main's; a lock that
#      changed together with the rules patch queue (MODULE.bazel's patches or
#      third_party/rules_patches/) is reported as such, not as drift
#   6. T-0086: tool/gen, the generation tool (standalone like tool/mcgen):
#      `pub get --offline`, `dart analyze --fatal-infos`, `dart test`. Its
#      tests run code generators, so they are a local gate, never CI (ADR-0019)
#   tool/checks/T-0065-AC5_gates.sh [--out FILE] [--role R]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
rc=0
log="$(mktemp)"
trap 'rm -f "$log"' EXIT
step() {  # step <label> <command...>
  local label="$1"; shift
  if "$@" > "$log" 2>&1; then
    report "- PASS: $label"
  else
    report "- **FAIL**: $label" '```' "$(tail -20 "$log")" '```'
    rc=1
  fi
}
report "# T-0065-AC5: tool/mcgen gates" "" "HEAD \`$(git rev-parse --short HEAD)\`" ""
step "pub get --offline in tool/mcgen" bash -c 'cd tool/mcgen && fvm dart pub get --offline'
step "pub get --offline in tool/loc" bash -c 'cd tool/loc && fvm dart pub get --offline'
step "format gate with nested .dart_tool in tool/mcgen and tool/loc (P-117)" tool/checks/lib/format_gate.sh
step "dart analyze tool/mcgen" bash -c 'cd tool/mcgen && fvm dart analyze --fatal-infos'
step "dart test tool/mcgen" bash -c 'cd tool/mcgen && fvm dart test --reporter=expanded'
if grep -aqE "All tests passed|Some tests failed" "$log"; then
  report "  - $(grep -aE 'All tests passed|Some tests failed' "$log" | tail -1)"
fi
# T-0092: the `generators` tests (the analyze step runs the stock code generators) are out of CI
# (ci.sh gate 6 excludes the tag), so this gate is where they run. A skip is an error here (it was
# silent when the root had no pub get, P-131 f): --run-skipped runs them, and the JSON stream must
# show at least $min_gen of them, none skipped, none failed.
min_gen=5
gen_json="$(mktemp)"
step "T-0092 the generators-tagged tests run, none skipped" bash -c '
  cd tool/mcgen && fvm dart test -t generators --run-skipped --reporter json > "$1"; rc=$?
  read -r ran skipped bad < <(python3 -I -c "
import json, sys
done = [e for e in map(json.loads, open(sys.argv[1])) if e.get(\"type\") == \"testDone\" and not e.get(\"hidden\")]
print(len(done), sum(1 for e in done if e.get(\"skipped\")), sum(1 for e in done if e[\"result\"] != \"success\"))
" "$1")
  echo "ran=$ran skipped=$skipped not-success=$bad exit=$rc"
  [[ $rc -eq 0 && $skipped -eq 0 && $bad -eq 0 && $ran -ge "$2" ]]
' _ "$gen_json" "$min_gen"
rm -f "$gen_json"
step "pubspec.lock unchanged against origin/main" \
  git diff --quiet origin/main -- pubspec.lock
if git diff --quiet origin/main -- MODULE.bazel.lock; then
  report "- PASS: MODULE.bazel.lock unchanged against origin/main"
elif ! git diff --quiet origin/main -- MODULE.bazel third_party/rules_patches; then
  report "- PASS: MODULE.bazel.lock changed together with the rules patch queue in this branch (MODULE.bazel or third_party/rules_patches/ differ from origin/main): expected, review the queue change"
else
  report "- **FAIL**: MODULE.bazel.lock drifted from origin/main with no queue change"
  rc=1
fi
step "pub get --offline in tool/gen" bash -c 'cd tool/gen && fvm dart pub get --offline'
step "dart analyze tool/gen" bash -c 'cd tool/gen && fvm dart analyze --fatal-infos'
step "dart test tool/gen" bash -c 'cd tool/gen && fvm dart test --reporter=expanded'
if grep -aqE "All tests passed|Some tests failed" "$log"; then
  report "  - $(grep -aE 'All tests passed|Some tests failed' "$log" | tail -1)"
fi
finish T-0065-AC5 "$rc"
