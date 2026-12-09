#!/bin/bash
# T-0029-AC3: the scaffold writes a stub for each missing step into
# test/feature/step/, leaves existing steps alone, and names no shared step.
# Since ADR-0019 the scaffold is `tool/gen.sh --scaffold <package>` (the Bazel
# target //tool/bdd:scaffold is gone); since T-0094 OPT 3 the shared steps are
# `utility/mc_test_steps/lib/<group>/<step>.dart`, each imported by its own
# URI, and a table stub imports `package:mc_test_steps/data_table.dart`.
# Runs on spike/bdd_sample with a probe feature, and restores the package
# (git checkout + removal of what it wrote) on exit.
#   tool/checks/T-0029-AC3_scaffold.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
rc=0
PKG=spike/bdd_sample
report "# T-0029-AC3: scaffold writes step stubs" ""
before_status="$(git status --porcelain "$PKG")"
if [[ -n "$before_status" ]]; then
  report "- FAIL: $PKG is not clean before the check:" '```' "$before_status" '```'
  finish T-0029-AC3 1
fi
probe=$PKG/test/feature/t0029_ac3_probe.feature
log="$(mktemp)"
cleanup() {
  git checkout -q -- "$PKG"
  git clean -q -fd -- "$PKG"
  rm -f "$log"
}
trap cleanup EXIT
existing=$PKG/test/feature/step/i_open_the_greeting.dart
sum_before="$(shasum < "$existing")"
cat > "$probe" <<'FEATURE'
Feature: New behaviour
  Scenario: Two new steps and two known ones
    Given the backend serves {'greeting.basic'}
    When I open the greeting
    And I wave {2} times
    Then the greeting rows are
      | 'text' |
      | 'Hi'   |
FEATURE
tool/gen.sh --scaffold "$PKG" > "$log" 2>&1
code=$?
report "\`tool/gen.sh --scaffold $PKG\` (exit $code)" '```' "$(grep '^scaffold:' "$log")" '```'
[[ $code == 0 ]] || rc=1
step=$PKG/test/feature/step
for f in i_wave_times.dart the_greeting_rows_are.dart; do
  if [[ -f "$step/$f" ]]; then
    report "### test/feature/step/$f" '```dart' "$(cat "$step/$f")" '```'
  else
    report "- FAIL: no stub test/feature/step/$f"; rc=1
  fi
done
grep -q 'Future<void> iWaveTimes(WidgetTester tester, num param1)' "$step/i_wave_times.dart" 2>/dev/null \
  || { report "- FAIL: i_wave_times.dart has the wrong signature"; rc=1; }
grep -q "import 'package:mc_test_steps/data_table.dart' as bdd;" "$step/the_greeting_rows_are.dart" 2>/dev/null \
  || { report "- FAIL: the data-table stub does not use mc_test_steps' DataTable library"; rc=1; }
n="$(find "$step" -type f | wc -l | tr -d ' ')"
[[ "$n" == 3 ]] && report "- exactly 3 step files: the existing one and the 2 stubs (no stub for shared steps)" \
  || { report "- FAIL: $n step files, expected 3"; rc=1; }
[[ "$(shasum < "$existing")" == "$sum_before" ]] && report "- the existing step is unchanged" \
  || { report "- FAIL: the existing step was rewritten"; rc=1; }
tool/gen.sh --scaffold "$PKG" > "$log" 2>&1
grep -q 'every step is defined' "$log" && report "- a second run writes nothing" \
  || { report "- FAIL: the second run wrote again"; rc=1; }

# Phase 2: the stubs build under the package's lint gate, once tool/gen.sh has
# generated the probe's test (the committed-output rule, ADR-0019).
tool/gen.sh "$PKG" > "$log" 2>&1
code=$?
report "" "## The stubs build under \`--config=lint\`" "\`tool/gen.sh $PKG\`: exit $code"
[[ $code == 0 ]] || { report '```' "$(tail -20 "$log")" '```'; rc=1; }
bzw build --lockfile_mode=error --config=lint //$PKG:bdd_test > "$log" 2>&1
code=$?
report "\`tool/bazelw build --config=lint //$PKG:bdd_test\` (dart_analyze + dart_format on the stubs): exit $code"
if [[ $code != 0 ]]; then
  report '```' "$(plain "$log" | grep -E 'ERROR|info -|warning -|error -|Changed' | head -20)" '```'
  report "- FAIL: the scaffolded stubs do not build cleanly"; rc=1
fi
cleanup
trap - EXIT
[[ "$(git status --porcelain "$PKG")" == "$before_status" ]] \
  && report "- probe feature, stubs and regenerated files removed; $PKG is as before" \
  || { report "- FAIL: $PKG changed"; rc=1; }
finish T-0029-AC3 $rc
