#!/bin/bash
# T-0078-AC3: the interactive archetype generalises past its one exemplar. Two
# throwaway IX modules with other engines and rules (tool/mcgen/test/fixtures/
# zz_ix_timed and zz_ix_untimed: the spec and the hand-written owned files of
# each) are, one after the other,
#   1. copied into feature/zz_probe/<module>;
#   2. generated there by `mcgen gen` (the managed files), then `mcgen wire`
#      (flow_scope.dart) and `mcgen buildgen` (BUILD.bazel); `wire` does not
#      route an IX flow yet (ADR-0018), so it may only warn;
#   3. analysed with mc_analysis (`bazel build --config=lint`), with no issue;
#   4. tested under Bazel: its BDD suite, including a rule-driven Scenario
#      Outline;
# and deleted again, whatever happens. Never committed (task scope).
#   zz_ix_timed:   a timed round (ticker, countdown, pauses), flat scoring
#                  with a quick-answer bonus, no hint.
#   zz_ix_untimed: an untimed round: no clock, no timeout, one point per
#                  correct answer, no pauses.
#   tool/mcgen/tool/T-0078-AC3_ix_probe.sh [--out FILE] [--role R]
# MC_BAZEL_STARTUP (e.g. "--output_base=/tmp/mc-ob-T-0078-engineer") picks the
# Bazel server, as for every tool/checks script.
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/../../checks/lib.sh"
cd "$REPO" || exit 2
if [[ -e feature/zz_probe ]]; then
  echo "feature/zz_probe exists; remove it first (this script owns it)" >&2
  exit 2
fi
read -r -a DART <<< "${MC_DART:-fvm dart}"
log="$(mktemp)"
trap 'rm -rf "$REPO/feature/zz_probe"; rm -f "$log"' EXIT
rc=0
step() {  # step <label> <command...>
  local label="$1"; shift
  if "$@" > "$log" 2>&1; then
    report "- PASS: $label"
  else
    report "- **FAIL**: $label" '```' "$(plain "$log" | tail -30)" '```'
    rc=1
  fi
}
MODS="zz_ix_timed zz_ix_untimed"
report "# T-0078-AC3: two throwaway interactive modules" "" "HEAD \`$(git rev-parse --short HEAD)\`" ""
for mod in $MODS; do
  PROBE=feature/zz_probe/$mod
  report "## $mod"
  mkdir -p "$PROBE"
  cp -R "tool/mcgen/test/fixtures/$mod/." "$PROBE/"
  # The owned files are stored as *.fixture so that no analyzer, formatter or
  # Bazel package sees them in the fixtures directory.
  while IFS= read -r f; do mv "$f" "${f%.fixture}"; done < <(find "$PROBE" -name '*.fixture')
  step "mcgen gen $mod" "${DART[@]}" run tool/mcgen/bin/mcgen.dart gen "$mod"
  step "mcgen wire $PROBE (its flow scope; an IX flow is not routed yet)" "${DART[@]}" run tool/mcgen/bin/mcgen.dart wire "$PROBE"
  if plain "$log" | grep -qi "warning"; then
    report "  - wire warned: $(plain "$log" | grep -i warning | head -1)"
  fi
  step "mcgen buildgen $PROBE" "${DART[@]}" run tool/mcgen/bin/mcgen.dart buildgen "$PROBE"
  # T-0086 (ADR-0019): gen ran tool/gen.sh already; wire's flow scope came
  # after it, so generate once more and prove the committed shape is fresh.
  step "tool/gen.sh $PROBE" tool/gen.sh "$PROBE"
  step "tool/gen.sh --check $PROBE" tool/gen.sh --check "$PROBE"
  report "  - $(find "$PROBE" -type f | wc -l | tr -d ' ') files after generation"
  step "mcgen gen --check $mod (idempotent)" "${DART[@]}" run tool/mcgen/bin/mcgen.dart gen --check "$mod"
done
for mod in $MODS; do
  PROBE=feature/zz_probe/$mod
  step "bazel build --config=lint //$PROBE/... (mc_analysis, no issue)" bzw build --config=lint "//$PROBE/..."
done
for mod in $MODS; do
  PROBE=feature/zz_probe/$mod
  step "bazel test //$PROBE/... (uncached)" bzw test --nocache_test_results --test_output=errors "//$PROBE/..."
  if [[ -f "bazel-testlogs/$PROBE/bdd_test/test.log" ]]; then
    report "  - BDD scenarios: $(grep -c '^  PASS ' "bazel-testlogs/$PROBE/bdd_test/test.log") passed, $(grep -c '^  FAIL ' "bazel-testlogs/$PROBE/bdd_test/test.log") failed"
  fi
  for t in bdd_test; do
    if plain "$log" | grep -q "//$PROBE:$t .*PASSED"; then
      report "  - //$PROBE:$t PASSED"
    else
      report "  - **//$PROBE:$t not PASSED**"
      rc=1
    fi
  done
done
finish T-0078-AC3 "$rc"
