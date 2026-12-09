#!/bin/bash
# T-0079-AC2: a generated flow joins a group the app had by hand, and a
# form-wizard flow ends with its result, with mcgen alone. In a temp copy of
# the checkout (never the checkout itself):
#   1. copy every tracked (and untracked, not ignored) file; add two specs,
#      the only hand-written additions (step 6 lists everything else):
#        tool/mcgen/test/fixtures/zz_universe_probe/mcgen.yaml as
#          feature/characters/zz_universe_probe/mcgen.yaml (list-detail, of
#          the characters domain: it joins universe, whose routes.yaml makes
#          the group wire's);
#        tool/mcgen/test/fixtures/zz_fw_probe/mcgen.yaml as
#          feature/zz_probe/zz_fw_probe/mcgen.yaml (a form-wizard skeleton:
#          a result route under /me in a generated group);
#   2. mcgen gen for both, then mcgen wire, then mcgen buildgen;
#   3. the same with --check: up to date (idempotent);
#   4. bazel build --config=sim //app/mini_client:mini_client_ios;
#   4b. bazel build --config=lint //... (analysis and format, T-0094);
#   5. bazel test //...: among them universe's generated drift test, the
#      generated group's test (the FW route returns its result to the caller
#      through GeneratedFlows), and //app/mini_client:catalogue_test, which
#      opens both flows from /catalogue (the FW one asks for sign-in first);
#   6. every file that differs between the checkout and the copy;
#   and deletes the copy and shuts its Bazel server down, whatever happens.
#   tool/mcgen/tool/T-0079-AC2_group_probe.sh [--out FILE] [--role R]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../../checks/lib.sh"
cd "$REPO" || exit 2
read -r -a DART <<< "${MC_DART:-fvm dart}"
role="${ROLE:-engineer}"
COPY="$(mktemp -d "/tmp/mc-T-0079-probe-$role-XXXXXX")"
OB="/tmp/mc-ob-T-0079-ac2-$role"
log="$(mktemp)"
cleanup() {
  (cd "$COPY" 2>/dev/null && "$REPO/tool/bazelw" --output_base="$OB" shutdown >/dev/null 2>&1)
  rm -rf "$COPY" "$log"
}
trap cleanup EXIT
rc=0
step() {  # step <label> <command...>
  local label="$1"; shift
  if "$@" > "$log" 2>&1; then
    report "- PASS: $label"
  else
    report "- **FAIL**: $label" '```' "$(plain "$log" | tail -40)" '```'
    rc=1
  fi
}
mcg() { "${DART[@]}" run "$REPO/tool/mcgen/bin/mcgen.dart" "$@" --root "$COPY"; }
cbz() { (cd "$COPY" && "$REPO/tool/bazelw" --output_base="$OB" "$@"); }

report "# T-0079-AC2: a flow joins a hand-built group, and a FW flow returns its result" "" \
  "HEAD \`$(git rev-parse --short HEAD)\`, copy \`$COPY\` (deleted afterwards)" ""
# Tracked and untracked files, minus deleted ones (macOS rsync has no
# --ignore-missing-args).
git ls-files -co --exclude-standard -z \
  | python3 -I -c 'import os, sys; sys.stdout.buffer.write(b"\0".join(n for n in sys.stdin.buffer.read().split(b"\0") if n and os.path.lexists(n)))' \
  | rsync -a --from0 --files-from=- ./ "$COPY/"
LD=feature/characters/zz_universe_probe
FW=feature/zz_probe/zz_fw_probe
mkdir -p "$COPY/$LD" "$COPY/$FW"
cp tool/mcgen/test/fixtures/zz_universe_probe/mcgen.yaml "$COPY/$LD/mcgen.yaml"
cp tool/mcgen/test/fixtures/zz_fw_probe/mcgen.yaml "$COPY/$FW/mcgen.yaml"
report "- the copy: $(cd "$COPY" && find . -type f | wc -l | tr -d ' ') files; the two hand-written additions: \`$LD/mcgen.yaml\`, \`$FW/mcgen.yaml\`"
before="$(mktemp)"
(cd "$COPY" && find . -type f -not -path './bazel-*' -exec shasum {} + | sort -k2) > "$before"

step "mcgen gen zz_universe_probe zz_fw_probe" mcg gen zz_universe_probe zz_fw_probe
step "mcgen wire" mcg wire
step "mcgen buildgen" mcg buildgen
plain "$log" | tail -1 | sed 's/^/  - /' >> "$REPORT"
step "mcgen gen --check zz_universe_probe zz_fw_probe (idempotent)" mcg gen --check zz_universe_probe zz_fw_probe
step "mcgen wire --check (idempotent)" mcg wire --check
step "mcgen buildgen --check (idempotent)" mcg buildgen --check

report "" "## Files mcgen wrote in the copy" "" '```'
(cd "$COPY" && find . -type f -not -path './bazel-*' -exec shasum {} + | sort -k2) \
  | diff "$before" - | sed -n 's/^> [0-9a-f]* *\.\///p' | sort -u >> "$REPORT"
report '```' ""
rm -f "$before"

step "bazel build --config=sim //app/mini_client:mini_client_ios" \
  cbz build --config=sim //app/mini_client:mini_client_ios
# T-0094: `bazel test` no longer runs the analysis and format aspects; the lint
# gate does, over every target (the generated module's tests included).
step "bazel build --config=lint //..." \
  cbz build --lockfile_mode=error --config=lint //...
step "bazel test --lockfile_mode=error //..." \
  cbz test --lockfile_mode=error --test_output=errors //...
results="$(plain "$log")"
grep -E "Executed [0-9]+ out of" <<< "$results" | sed 's/^/  - /' >> "$REPORT"
# Not `plain | grep -q`: grep -q exits at the first match, and under
# pipefail the SIGPIPE of the writer fails the test.
for t in //$LD:bdd_test //$LD:flow_scope_test //$FW:bdd_test //$FW:flow_scope_test \
         //app/wiring/universe_wiring:generated_routes_test //app/wiring/universe_wiring:routes_test \
         //app/wiring/zz_probe_wiring:routes_test \
         //app/mini_client:catalogue_test //app/mini_client:analytics_screens_test; do
  if grep -E "^$t +(\(cached\) )?PASSED" <<< "$results" > /dev/null; then
    report "  - $t PASSED"
  else
    report "  - **$t not PASSED**"
    rc=1
  fi
done
if [[ -f "$COPY/bazel-testlogs/app/mini_client/catalogue_test/test.log" ]]; then
  report "" "## //app/mini_client:catalogue_test in the copy" "" '```'
  grep -E "T-0074-AC3|All tests passed|Some tests failed" \
    "$COPY/bazel-testlogs/app/mini_client/catalogue_test/test.log" | head -20 >> "$REPORT"
  report '```'
fi
for t in app/wiring/zz_probe_wiring/routes_test app/wiring/universe_wiring/generated_routes_test; do
  if [[ -f "$COPY/bazel-testlogs/$t/test.log" ]]; then
    report "" "## //${t%/*}:${t##*/} in the copy" "" '```'
    grep -E "^  (PASS|FAIL) |All tests passed|Some tests failed|\+[0-9]+: " "$COPY/bazel-testlogs/$t/test.log" | tail -8 >> "$REPORT"
    report '```'
  fi
done
finish T-0079-AC2 "$rc"
