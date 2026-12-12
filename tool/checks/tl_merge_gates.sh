#!/bin/bash
# tool/checks/tl_merge_gates.sh: the Tech Lead's merge gates (ADR-0015, ADR-0019), run on the
# merge result before `git push origin HEAD:main`. One line per gate with its exit code and time;
# the per-gate logs go to the log directory. It never stops at the first failure, so one run
# shows everything that is red. Exit code: 0 only if every gate passed and the tree is clean.
#
#   tool/checks/tl_merge_gates.sh <log dir>
#
# Environment (optional):
#   MC_TL_OUTPUT_BASE  Bazel output base (default /tmp/mc-ob-TL-merge)
#   MC_TL_MIN_FREE_GB  free space the temporary directory's volume needs before anything runs (default 20); the
#                      generated-code check copies the tree (several GB) and its ENOSPC looked like a gate failure
#   MC_TL_PREFLIGHT_ONLY=1  stop after the free-space check (for its test)
#   MC_TL_GEN_SINCE   a git ref: use `tool/gen.sh --check --since <ref>` instead of `--check --all`
# The 20-run uncached flake check on new targets is not here: the engineer runs it per task
# (protocol DoD) and the TL repeats it when a handoff does not show it.
set -uo pipefail
ROOT="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)" || exit 2
cd "$ROOT" || exit 2
L="${1:?usage: tool/checks/tl_merge_gates.sh <log dir>}"
mkdir -p "$L"
# Preflight (T-0081): a full disk fails gates in confusing ways (a generator's ENOSPC read as a stale file).
need_gb="${MC_TL_MIN_FREE_GB:-20}"
free_gb=$(( $(df -Pk "${TMPDIR:-/tmp}" | awk 'NR==2 {print $4}') / 1048576 ))
if (( free_gb < need_gb )); then
  echo "tl_merge_gates: only ${free_gb} GB free on the volume of ${TMPDIR:-/tmp}; the gates need ${need_gb} GB (MC_TL_MIN_FREE_GB). Free space first (old /tmp/mc-ob-*, mc-gen-check-* directories, the Bazel disk cache); nothing was run." >&2
  exit 2
fi
[[ -z "${MC_TL_PREFLIGHT_ONLY:-}" ]] || { echo "preflight ok: ${free_gb} GB free (need ${need_gb})"; exit 0; }
OB="${MC_TL_OUTPUT_BASE:-/tmp/mc-ob-TL-merge}"
B=(tool/bazelw "--output_base=$OB")
rc=0
failed=()
run() {  # run <name> <command...>
  local n="$1" s e; shift
  s=$(date +%s); "$@" > "$L/$n.log" 2>&1; e=$?
  echo "$n EXIT $e ($(( $(date +%s) - s ))s)"
  [[ $e -eq 0 ]] || { rc=1; failed+=("$n"); }
}
mcgen() { (cd "$ROOT/tool/mcgen" && fvm dart run bin/mcgen.dart "$@"); }

run fork tool/rules_fork.sh check
run rootpubget fvm dart pub get --offline
if [[ -n "${MC_TL_GEN_SINCE:-}" ]]; then
  run gen_check_since tool/gen.sh --check --since "$MC_TL_GEN_SINCE"
else
  run gen_check_all tool/gen.sh --check --all
fi
run test "${B[@]}" test --lockfile_mode=error --keep_going //...
# T-0097: lint_all = the analysis and format checks plus everything //... builds (the gates' only build //...).
run lint "${B[@]}" build --lockfile_mode=error --config=lint_all //...
run arch "${B[@]}" run //tool/mc_arch_check:bin
run sim "${B[@]}" build --lockfile_mode=error --config=sim //app/mini_client:mini_client_ios
run format tool/checks/lib/format_gate.sh
run provenance tool/checks/T-0035-AC4_provenance.sh
# T-0091: every flutter_library lists its own pubspec.yaml in data (F-0091); same server as the gates above.
run pubspec_data env "MC_BAZEL_STARTUP=--output_base=$OB" tool/checks/T-0091-AC3_library_pubspec_data.sh
# T-0091 / ADR-0019: no code generator in the build (l10n.yaml, generator rule kinds, generator actions).
run no_generator env "MC_BAZEL_STARTUP=--output_base=$OB" tool/checks/T-0091-AC3_no_generator_in_build.sh
# T-0093 (F-0093): rules_dart's Dart SDK is the pinned Flutter's Dart (the dart_version pin moves with Flutter).
run dart_matches_flutter env "MC_BAZEL_STARTUP=--output_base=$OB" tool/checks/T-0093-AC3_dart_matches_flutter.sh
# T-0095 (U-0007, queue patch ai_rules_flutter/0001): one FlutterAssets for every test that bundles nothing of its own.
run one_test_asset_tree env "MC_BAZEL_STARTUP=--output_base=$OB" tool/checks/T-0095-AC1_one_test_asset_tree.sh
# T-0097: every tracked .dart file is checked by the Bazel analyzer or allow-listed with a reason.
run dart_files_in_targets env "MC_BAZEL_STARTUP=--output_base=$OB" tool/checks/T-0097-S3_dart_files_in_targets.sh
run mcgen_gates tool/checks/T-0065-AC5_gates.sh
run ci_infra tool/test/ci_infra_test.sh
run analyze_sh tool/test/analyze_test.sh
run dart_files_test tool/test/dart_files_in_targets_test.sh
run options_files tool/test/options_files_test.sh
run perf_unittest bash -c "cd '$ROOT/tool/perf' && python3 -I -m unittest discover -s tests"
run loc_tests bash -c "cd '$ROOT/tool/loc' && fvm dart test"
# T-0097: tool/gen and tool/loc are standalone packages the Bazel analyzer never sees (as CI gate 6).
run gen_analyze bash -c "cd '$ROOT/tool/gen' && fvm dart pub get --offline && fvm dart analyze --fatal-infos"
run loc_analyze bash -c "cd '$ROOT/tool/loc' && fvm dart pub get --offline && fvm dart analyze --fatal-infos"
run wire mcgen wire --check
run buildgen mcgen buildgen --check
run checkall mcgen check --all
run lintall mcgen spec lint --all
run fixtures mcgen fixtures --check
mods=()
while IFS= read -r spec; do mods+=("$ROOT/$(dirname "$spec")"); done \
  < <(git ls-files 'feature/*/mcgen.yaml' 'utility/*/mcgen.yaml' 'domain/*/mcgen.yaml')
run gencheck mcgen gen --check "${mods[@]}"
"${B[@]}" shutdown > /dev/null 2>&1
git status --porcelain > "$L/status.txt"
dirty=$(wc -l < "$L/status.txt" | tr -d ' ')
echo "dirty files: $dirty"
[[ "$dirty" == "0" ]] || { rc=1; failed+=("dirty tree"); }
grep -h "Executed" "$L/test.log" | tail -1
echo "mcgen gates (T-0065-AC5): $(tail -1 "$L/mcgen_gates.log")"
if [[ $rc -eq 0 ]]; then echo "RESULT: ALL GATES PASSED"; else echo "RESULT: FAILED (${failed[*]})"; fi
exit $rc
