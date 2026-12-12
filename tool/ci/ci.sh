#!/bin/bash
# tool/ci/ci.sh: the delivery gates, in order, stopping at the first failure (T-0068).
# CI (.github/workflows/ci.yml) and humans run this same script; it mirrors the TL merge gate
# of ADR-0015 minus the flake check and the review-only items.
#
#   tool/ci/ci.sh                  # all gates
#   tool/ci/ci.sh --list           # print the gate names and exit
#   tool/ci/ci.sh --only 5         # run just gate 5 (by number)
#   tool/ci/ci.sh --affected       # gates 2, 3, 10 and 11 narrow to what the change since the merge base with
#                                  # origin/main can affect (T-0081); the other gates are unchanged
#
# Affected mode is what CI runs on pushes to `fleet/**` and on pull requests; pushes to `main` and manual runs
# use the default (everything). Run `tool/ci/ci.sh --affected` on your branch to see exactly what CI will run.
# Gate 2 tests the affected tests, gate 3 lints every affected target, gate 10 builds the simulator app only when
# a changed file is in its closure, gate 11 runs the affected app-tagged tests. Each runs `//...` (or its full
# scope) when the selector says the build graph may have changed (MODULE.bazel, .bazelrc, *.bzl, lock files, the
# CI mechanism itself...) or when the merge base is missing (then with a warning, also as a GitHub annotation and
# in the job summary). Nothing selected is a PASS that says so in the log. The gate's name in the table says
# what ran. Gate 16 runs the selector's own unit tests.
#
# Environment (all optional; the defaults work on the dev Mac):
#   MC_BAZEL_STARTUP   extra Bazel startup options, e.g. "--output_base=/tmp/mc-ob-x"
#   MC_CI_CACHE_DIR    put the Bazel disk and repository caches under this directory instead of
#                      ~/.cache/mc-bazel (a cold, measurable cache; CI uses the default)
#   MC_CI_AFFECTED     1 = the same as --affected (the workflow sets it from the event and the ref)
#   MC_CI_BASE         the ref the change is measured against in affected mode (default origin/main)
#   MC_CI_LOG_DIR      where the per-gate logs and summary.md go (default: a fresh temp dir)
#   MC_BAZELISK        bazelisk binary; default Homebrew's, else `bazelisk` on PATH (tool/bazelw)
#   MC_DART            Dart command for the format gate; default `fvm dart` (tool/checks/lib/format_gate.sh).
#                      On a clean machine set it to `dart` with Flutter 3.47.7 on PATH.
# Without MC_DART and without `fvm`, `dart` on PATH is used (CI has no FVM).
set -uo pipefail

ROOT="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)" || exit 2
cd "$ROOT" || exit 2
BZW="$ROOT/tool/bazelw"
read -r -a STARTUP <<< "${MC_BAZEL_STARTUP:-}"
CACHE_FLAGS=()
if [[ -n "${MC_CI_CACHE_DIR:-}" ]]; then
  CACHE_FLAGS=("--disk_cache=$MC_CI_CACHE_DIR/disk" "--repository_cache=$MC_CI_CACHE_DIR/repo")
fi
LOG_DIR="${MC_CI_LOG_DIR:-$(mktemp -d)}"
mkdir -p "$LOG_DIR"
if [[ -z "${MC_DART:-}" ]] && ! command -v fvm >/dev/null 2>&1; then export MC_DART=dart; fi

bz() { "$BZW" ${STARTUP[@]+"${STARTUP[@]}"} "$@"; }  # bz <command> <args>: startup options first
# bzc <command> <args>: the command, then the cache flags, then the rest.
bzc() { local c="$1"; shift; bz "$c" ${CACHE_FLAGS[@]+"${CACHE_FLAGS[@]}"} "$@"; }

g_rules_fork()  { "$ROOT/tool/rules_fork.sh" check; }

# ---- Affected mode (T-0081) -------------------------------------------------------------------------------
# Gates 2, 3, 10 and 11 narrow themselves to what the change since the merge base with $MC_CI_BASE can affect;
# `main` and manual runs do not use the mode. The selector is tool/ci/affected_tests.sh (logic in
# tool/perf/affected.py), whose answers are Bazel's floor, never less than a warm `//...` would re-run:
#   --kind tests  the tests of the reverse closure (gates 2 and 11)
#   --kind all    every rule target of it (gate 3, lint)
#   --kind app    what of the change is in the simulator app's closure (gate 10; nothing: skip the build)
# "//..." means the build graph may have changed (MODULE.bazel, .bazelrc, *.bzl, the CI mechanism...);
# nothing means nothing is affected. Gates run in a pipeline, so the answers are cached in files of $LOG_DIR.
BASE_REF="${MC_CI_BASE:-origin/main}"
QARGS=()
for f in ${CACHE_FLAGS[@]+"${CACHE_FLAGS[@]}"}; do QARGS+=(--query-arg "$f"); done
CUR=0
label() { printf '%s\n' "$1" > "$LOG_DIR/gate-$CUR.label"; }  # the gate's name in the table says what ran
no_base() { [[ -e "$LOG_DIR/no-merge-base" ]]; }
# Loud, never silent: a checkout without the history makes the whole mode a no-op (T-0081 review, item 1).
warn_no_base() {
  local msg="affected mode is on but $BASE_REF has no merge base with HEAD in this checkout (a shallow clone, or no such ref): every narrowed gate runs its full scope"
  : > "$LOG_DIR/no-merge-base"
  echo "affected mode: $msg" >&2
  [[ -z "${GITHUB_ACTIONS:-}" ]] || echo "::warning title=Affected mode inactive (no merge base)::$msg" >&2
  [[ -z "${GITHUB_STEP_SUMMARY:-}" ]] || printf '\n> **Warning:** %s\n\n' "$msg" >> "$GITHUB_STEP_SUMMARY"
}
# selection <kind>: prints the targets, "//..." for everything, nothing for nothing (cached per run).
selection() {
  local kind="$1" f="$LOG_DIR/sel-$1.txt" mb out
  if [[ ! -e "$f" ]]; then
    if ! mb="$(git -C "$ROOT" merge-base "$BASE_REF" HEAD 2>/dev/null)"; then
      no_base || warn_no_base
      echo "//..." > "$f"
    else
      echo "affected mode: merge base ${mb:0:12}, HEAD $(git -C "$ROOT" rev-parse --short=12 HEAD), kind $kind" >&2
      out="$("$ROOT/tool/ci/affected_tests.sh" "$BASE_REF" --kind "$kind" --explain ${QARGS[@]+"${QARGS[@]}"})" \
        || { echo "affected mode: the selector failed" >&2; return 1; }
      if [[ -n "$out" ]]; then printf '%s\n' "$out" > "$f"; else : > "$f"; fi
    fi
  fi
  cat "$f"
}
# narrowed <name> <kind> <bazel command words...>: runs the command over the selection, or says why it does not.
#   <name> is the gate's base name; the label says what ran.
narrowed() {
  local name="$1" kind="$2"; shift 2
  local sel file="$LOG_DIR/targets-$kind-$CUR.txt"
  sel="$(selection "$kind")" || return 1
  if no_base; then
    label "$name //... (affected mode: no merge base)"; "$@" //...; return
  elif [[ -z "$sel" ]]; then
    label "$name (affected: nothing selected)"
    echo "affected mode: nothing selected by the change since the merge base: nothing to run (PASS)"
    return 0
  elif [[ "$sel" == "//..." ]]; then
    label "$name //... (affected: graph change)"
    echo "affected mode: the change can affect the build graph: running //..."
    "$@" //...; return
  fi
  printf '%s\n' "$sel" > "$file"
  label "$name (affected: $(wc -l < "$file" | tr -d ' ') targets)"
  echo "affected mode: $(wc -l < "$file" | tr -d ' ') target(s) (the list is $file)"
  "$@" --target_pattern_file="$file"
}
g_test() {
  [[ "$AFFECTED" == 1 ]] || { bzc test --config=ci //...; return; }
  narrowed "bazel test" tests bzc test --config=ci
}
# T-0097: `lint_all` is the checks plus everything the targets build (gate 3 is also CI's only `build //...`);
# `lint` alone builds the checks only (tool/analyze.sh).
g_lint() {
  [[ "$AFFECTED" == 1 ]] || { bzc build --config=ci --config=lint_all //...; return; }
  narrowed "bazel build lint" all bzc build --config=ci --config=lint_all
}
g_arch()        { bzc run --config=ci //tool/mc_arch_check:bin; }
g_format()      { "$ROOT/tool/checks/lib/format_gate.sh"; }
# tool/mcgen is a standalone pub package Bazel does not build (F-0065): pub get, analyze, test.
# MC_DART set (CI): online `pub get` (empty pub cache); else `fvm dart` with --offline, as the format gate.
g_mcgen() {
  local dart pub=() d
  read -r -a dart <<< "${MC_DART:-fvm dart}"
  pub=(pub get --offline); [[ -z "${MC_DART:-}" ]] || pub=(pub get)
  for d in tool/gen tool/loc tool/mcgen; do
    (cd "$ROOT/$d" && "${dart[@]}" "${pub[@]}") || return 1
  done
  # T-0097: the three standalone packages have no Bazel target, so the Bazel analyzer never sees them;
  # they are analysed here (tool/gen and tool/loc were analysed nowhere before).
  for d in tool/gen tool/loc tool/mcgen; do
    (cd "$ROOT/$d" && "${dart[@]}" analyze --fatal-infos) || return 1
  done
  cd "$ROOT/tool/mcgen" || return 1
  # T-0092: not the `generators` tests: they run the stock code generators (the analyze step), which
  # need the generator packages in the pub cache; CI runs no code generator (ADR-0019). The local
  # gate (tool/checks/T-0065-AC5_gates.sh) runs them.
  "${dart[@]}" test --reporter=expanded --exclude-tags generators || return 1
  # T-0074: the wire-owned files and the BUILD files buildgen covers equal a
  # fresh regeneration (plan 02 section 2.8: never edited by hand).
  "${dart[@]}" run bin/mcgen.dart wire --check --root "$ROOT" || return 1
  "${dart[@]}" run bin/mcgen.dart buildgen --check --root "$ROOT"
}
g_l10n()        { bzc run --config=ci //tool/l10n_check:bin -- "$ROOT"; }
g_provenance()  { "$ROOT/tool/checks/T-0035-AC4_provenance.sh"; }
g_overlays()    { "$ROOT/tool/checks/T-0058-AC4_no_direct_overlays.sh"; }
g_sim() {
  local app=//app/mini_client:mini_client_ios sel
  [[ "$AFFECTED" == 1 ]] || { bzc build --config=ci --config=sim "$app"; return; }
  sel="$(selection app)" || return 1
  if no_base; then label "sim app build (affected mode: no merge base)"
  elif [[ -z "$sel" ]]; then
    label "sim app build (skipped: app closure unchanged)"
    echo "affected mode: no changed file is in the closure of $app and none is a graph file: the app build is skipped (PASS)"
    return 0
  elif [[ "$sel" == "//..." ]]; then label "sim app build (affected: graph change)"
  else label "sim app build (affected: closure changed)"; fi
  bzc build --config=ci --config=sim "$app"
}
# T-0091: every first-party flutter_library lists its own pubspec.yaml in `data`, or the app's asset
# tool skips it and everything behind it without an error (F-0091). A query, no generator.
g_pubspec_data() { "$ROOT/tool/checks/T-0091-AC3_library_pubspec_data.sh"; }
# T-0091 / ADR-0019: no code generator in the build (no l10n.yaml, no generator rule kind, no generator
# action in the app's graph). Queries only; the aquery reuses gate 10's analysis.
g_no_generator() { "$ROOT/tool/checks/T-0091-AC3_no_generator_in_build.sh"; }
# T-0093 (F-0093): rules_dart's Dart SDK (its repository-phase tools) is the pinned Flutter SDK's Dart. Repository
# mappings and a fetch of the two SDK repositories; no build.
g_dart_matches_flutter() { "$ROOT/tool/checks/T-0093-AC3_dart_matches_flutter.sh"; }
# T-0095 (U-0007, queue patch ai_rules_flutter/0001): the tests share one asset tree, //:test_assets (1 FlutterAssets,
# not one per test), with a negative control. Two aqueries; no action runs.
g_one_test_asset_tree() { "$ROOT/tool/checks/T-0095-AC1_one_test_asset_tree.sh"; }
# T-0097: every tracked .dart file is checked by the Bazel analyzer or allow-listed with a reason (queries only).
g_dart_files_in_targets() { "$ROOT/tool/checks/T-0097-S3_dart_files_in_targets.sh"; }
g_apptests() {
  local q sel file="$LOG_DIR/app-tests.txt" qf="$LOG_DIR/app-query.txt"
  if [[ "$AFFECTED" != 1 ]] || { sel="$(selection tests)" || return 1; no_base || [[ "$sel" == "//..." ]]; }; then
    [[ "$AFFECTED" != 1 ]] || label "app-tagged tests (affected: everything)"
    q="$(bz query 'attr(tags, "\bapp\b", tests(//...))' 2>/dev/null)" || return 1
    if [[ -z "$q" ]]; then echo "no app-tagged tests; nothing to run"; return 0; fi
    bzc test --config=ci --config=app //...; return
  fi
  if [[ -z "$sel" ]]; then
    label "app-tagged tests (affected: nothing selected)"; echo "affected mode: no test is affected: nothing to run (PASS)"; return 0
  fi
  # the app-tagged tests among gate 2's selection
  printf 'attr(tags, "\\bapp\\b", set(%s))\n' "$(tr '\n' ' ' <<< "$sel")" > "$qf"
  q="$(bz query --query_file="$qf" 2>/dev/null)" || return 1
  if [[ -z "$q" ]]; then
    label "app-tagged tests (affected: none selected)"; echo "affected mode: no app-tagged test among the affected tests: nothing to run (PASS)"; return 0
  fi
  printf '%s\n' "$q" > "$file"
  label "app-tagged tests (affected: $(wc -l < "$file" | tr -d ' ') targets)"
  echo "affected mode: $(wc -l < "$file" | tr -d ' ') app-tagged target(s) (the list is $file)"
  bzc test --config=ci --config=app --target_pattern_file="$file"
}
# T-0081: the selector's own unit tests and the stub-driven tests of this script's affected mode, of gen.sh's
# cleanup and of the merge gates' preflight, run with CI's variables exported and again in an empty environment
# (seconds; the rest of tool/perf/tests runs in the TL merge gates).
# Bytecode is not written: a __pycache__ in the tree would be an untracked file the selector sees.
g_selector_tests() {
  (cd "$ROOT/tool/perf/tests" && PYTHONDONTWRITEBYTECODE=1 python3 -m unittest -v test_t0081_ac5 test_t0094_ac1.AffectedTest) \
    && env MC_CI_AFFECTED=1 GITHUB_ACTIONS=true "$ROOT/tool/test/ci_infra_test.sh" \
    && env -i PATH="$PATH" HOME="$HOME" "$ROOT/tool/test/ci_infra_test.sh" \
    && "$ROOT/tool/test/analyze_test.sh" \
    && "$ROOT/tool/test/dart_files_in_targets_test.sh" \
    && "$ROOT/tool/test/options_files_test.sh"  # T-0097: tool/analyze.sh, gate 17's verdict, the options files
}

NAMES=("rules_fork.sh check" "bazel test //..." "bazel build lint //..." "mc_arch_check" "format gate" "mcgen analyze, test, wire and buildgen --check" \
       "l10n_check" "flow_builder provenance" "no direct overlays" "sim app build" "app-tagged tests" \
       "flutter_library pubspec in data" "no code generator in the build" "Dart matches Flutter's Dart" "one test asset tree" \
       "affected-mode unit tests" "every .dart file analysed or allow-listed")
FUNCS=(g_rules_fork g_test g_lint g_arch g_format g_mcgen g_l10n g_provenance g_overlays g_sim g_apptests g_pubspec_data g_no_generator \
       g_dart_matches_flutter g_one_test_asset_tree g_selector_tests g_dart_files_in_targets)

only=""
AFFECTED="${MC_CI_AFFECTED:-0}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --list) for i in "${!NAMES[@]}"; do echo "$((i+1)). ${NAMES[$i]}"; done; exit 0 ;;
    --only) only="${2:?--only needs a gate number}"; shift 2 ;;
    --affected) AFFECTED=1; shift ;;
    *) echo "usage: tool/ci/ci.sh [--list] [--only N] [--affected]" >&2; exit 2 ;;
  esac
done
[[ "$AFFECTED" == 1 ]] || AFFECTED=0

rm -f "$LOG_DIR"/sel-*.txt "$LOG_DIR"/no-merge-base "$LOG_DIR"/gate-*.label  # nothing cached from an earlier run
SUMMARY="$LOG_DIR/summary.md"
printf '| # | Gate | Result | Seconds |\n|---|---|---|---|\n' > "$SUMMARY"
echo "ci.sh: repo $ROOT, logs $LOG_DIR, mode $([[ $AFFECTED == 1 ]] && echo "affected (base ${MC_CI_BASE:-origin/main})" || echo "everything")"
total_start=$SECONDS
rc=0
for i in "${!NAMES[@]}"; do
  n=$((i+1))
  [[ -z "$only" || "$only" == "$n" ]] || continue
  echo "::group::[$n/${#NAMES[@]}] ${NAMES[$i]}"
  echo "===== [$n/${#NAMES[@]}] ${NAMES[$i]} ====="
  start=$SECONDS
  CUR=$n
  ${FUNCS[$i]} 2>&1 | tee "$LOG_DIR/gate-$n.log"
  gate_rc=${PIPESTATUS[0]}
  took=$((SECONDS - start))
  echo "::endgroup::"
  shown="${NAMES[$i]}"; [[ ! -f "$LOG_DIR/gate-$n.label" ]] || shown="$(cat "$LOG_DIR/gate-$n.label")"
  if [[ $gate_rc -eq 0 ]]; then
    echo "| $n | $shown | PASS | $took |" >> "$SUMMARY"
    echo "===== PASS [$n] $shown (${took}s) ====="
  else
    echo "| $n | $shown | **FAIL** | $took |" >> "$SUMMARY"
    echo "===== FAIL [$n] $shown (${took}s, exit $gate_rc) =====" >&2
    rc=1
    break
  fi
done
echo "| | total | $([[ $rc -eq 0 ]] && echo PASS || echo FAIL) | $((SECONDS - total_start)) |" >> "$SUMMARY"
cat "$SUMMARY"
[[ -z "${GITHUB_STEP_SUMMARY:-}" ]] || cat "$SUMMARY" >> "$GITHUB_STEP_SUMMARY"
exit $rc
