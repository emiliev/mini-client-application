#!/bin/bash
# T-0077-AC3: the settings archetype generalises past its exemplars. Two
# throwaway ST modules, each a spec only (the archetype's skeleton writes the
# rest):
#   - zz_st_choices: a choices page (a theme mode and a density) bound to the
#     app-wide appearance;
#   - zz_st_index: an index page whose three rows call navigator methods.
# Each is
#   1. generated into feature/zz_probe/<module> by `mcgen gen`, then
#      `mcgen wire` (flow_scope.dart; the app's glue only warns for an ST
#      module) and `mcgen buildgen` (BUILD.bazel);
#   2. analysed with mc_analysis (`bazel build --config=lint`), with no issue;
#   3. tested under Bazel: its BDD suite and its architecture test;
# and deleted again, whatever happens. Never committed (task scope).
#   tool/mcgen/tool/T-0077-AC3_st_probe.sh [--out FILE] [--role R]
# MC_BAZEL_STARTUP (e.g. "--output_base=/tmp/mc-ob-T-0077-engineer") picks the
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
report "# T-0077-AC3: throwaway settings modules" "" "HEAD \`$(git rev-parse --short HEAD)\`" ""
for m in zz_st_choices zz_st_index; do
  P=feature/zz_probe/$m
  report "## $m"
  mkdir -p "$P"
  cp "tool/mcgen/test/fixtures/$m/mcgen.yaml" "$P/mcgen.yaml"
  step "mcgen gen $m" "${DART[@]}" run tool/mcgen/bin/mcgen.dart gen "$m"
  # Its root-import list and BUILD.bazel are `mcgen wire`'s and `mcgen
  # buildgen`'s (ADR-0018): the module's own only, not the app's glue.
  step "mcgen wire $P (its flow scope)" "${DART[@]}" run tool/mcgen/bin/mcgen.dart wire "$P"
  step "mcgen buildgen $P" "${DART[@]}" run tool/mcgen/bin/mcgen.dart buildgen "$P"
  # T-0086 (ADR-0019): gen ran tool/gen.sh already; wire's flow scope came
  # after it, so generate once more and prove the committed shape is fresh.
  step "tool/gen.sh $P" tool/gen.sh "$P"
  step "tool/gen.sh --check $P" tool/gen.sh --check "$P"
  report "  - $(find "$P" -type f | wc -l | tr -d ' ') files generated"
  step "mcgen gen --check $m (idempotent)" "${DART[@]}" run tool/mcgen/bin/mcgen.dart gen --check "$m"
  step "bazel build --config=lint //$P/... (mc_analysis, no issue)" bzw build --config=lint "//$P/..."
  step "bazel test //$P/... (uncached)" bzw test --nocache_test_results --test_output=errors "//$P/..."
  if [[ -f "bazel-testlogs/$P/bdd_test/test.log" ]]; then
    report "  - BDD scenarios: $(grep -c '^  PASS ' "bazel-testlogs/$P/bdd_test/test.log") passed, $(grep -c '^  FAIL ' "bazel-testlogs/$P/bdd_test/test.log") failed"
  fi
  summary="$(bzw test "//$P/..." 2>&1)"
  for t in architecture_test bdd_test; do
    if grep -q "//$P:$t .*PASSED" <<< "$summary"; then
      report "  - //$P:$t PASSED"
    else
      report "  - **//$P:$t not PASSED**"
      rc=1
    fi
  done
done
finish T-0077-AC3 "$rc"
