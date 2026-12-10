#!/bin/bash
# tool/gen.sh: the one way to generate code in this repo (ADR-0019, T-0086).
# Generated files are committed; Bazel compiles them as plain sources and runs
# no generator.
#
#   tool/gen.sh --all                       # every package
#   tool/gen.sh feature/characters/characters_list [<package dir>...]
#   tool/gen.sh --check --all               # TL merge gate / engineer DoD (not CI)
#   tool/gen.sh --check -v <package dir>    # also show the stale diffs
#   tool/gen.sh --scaffold <package dir>    # stubs for undefined BDD steps
#
# Runs the stock generators with the pinned SDK (.fvmrc, through FVM; MC_DART
# names another `dart` of the same Flutter): freezed, json_serializable,
# retrofit, go_router_builder and injectable through build_runner in an
# overlay per package (tool/build_runner_overlay), `flutter gen-l10n`, and the
# BDD generator (tool/gen/lib/src/bdd). Details: tool/gen/lib/src/gen.dart.
#
# Exit: 0 done (or nothing stale), 1 a generator failed (or --check found
# stale, missing or orphaned files), 2 bad usage.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ -n "${MC_DART:-}" ]]; then
  DART=("$MC_DART")
else
  DART=(fvm dart)
fi

# Resolve what the generators need, offline (nothing is fetched): the root
# workspace (the packages the generated code is analysed against), the two
# generator toolchains and tool/gen itself. Only when not resolved yet.
resolve() {
  local dir=$1
  if [[ ! -f "$dir/.dart_tool/package_config.json" || "$dir/pubspec.lock" -nt "$dir/.dart_tool/package_config.json" ]]; then
    (cd "$dir" && "${DART[@]}" pub get --offline >/dev/null) ||
      { echo "tool/gen.sh: \`dart pub get --offline\` failed in ${dir#"$ROOT"/} (is the pub cache warm?)" >&2; exit 1; }
  fi
}
resolve "$ROOT"
resolve "$ROOT/tool/build_runner_overlay"
resolve "$ROOT/tool/build_runner_overlay/injectable"
resolve "$ROOT/tool/gen"

rc=0
# T-0081: `--check` copies the tree into a temporary directory (up to 3.6 GB) that the generator removes itself,
# but not when the run is interrupted or killed: three were left behind. It is made inside a directory of this
# script's own (TMPDIR for the child), which an EXIT, INT or TERM trap removes, whatever happens to the child.
GEN_TMP="" GEN_PID=""
for a in "$@"; do
  if [[ "$a" == "--check" ]]; then GEN_TMP="$(mktemp -d "${TMPDIR:-/tmp}/mc-gen-check-run.XXXXXX")"; fi
done
gen_cleanup() {
  if [[ -n "$GEN_PID" ]]; then
    pkill -TERM -P "$GEN_PID" 2>/dev/null || true   # the dart VM behind the `fvm` wrapper
    kill "$GEN_PID" 2>/dev/null || true
  fi
  [[ -z "$GEN_TMP" ]] || rm -rf "$GEN_TMP"
}
trap gen_cleanup EXIT
trap 'gen_cleanup; trap - EXIT; exit 130' INT
trap 'gen_cleanup; trap - EXIT; exit 143' TERM
# In the background and waited for, so that a signal runs the trap at once instead of after the child.
TMPDIR="${GEN_TMP:-${TMPDIR:-/tmp}}" "${DART[@]}" --packages="$ROOT/tool/gen/.dart_tool/package_config.json" "$ROOT/tool/gen/bin/gen.dart" "$@" &
GEN_PID=$!
wait "$GEN_PID" || rc=$?
GEN_PID=""

# T-0094 OPT 3: a BDD suite depends on the shared steps and test utilities its
# generated tests import, and buildgen derives those deps from them. So after
# generating, bring the BUILD files buildgen owns (feature packages, generated
# wiring groups) up to date; with --check, fail when one is stale. A
# hand-written BUILD file is checked by gen itself (MISSING_DEP lines).
# MC_GEN_NO_BUILDGEN=1 skips this (the mcgen tests' throwaway workspaces).
check=0; scaffold=0; all=0; since=0; dirs=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --check) check=1 ;;
    --scaffold) scaffold=1 ;;
    --all) all=1 ;;
    --since) since=1; shift ;;
    --jobs) shift ;;
    -*) ;;
    *) dirs+=("$1") ;;
  esac
  shift
done
if [[ $rc -eq 0 && $scaffold -eq 0 && -z "${MC_GEN_NO_BUILDGEN:-}" && -d "$ROOT/tool/mcgen" ]]; then
  resolve "$ROOT/tool/mcgen"
  bg=(buildgen --root "$ROOT")
  [[ $check -eq 1 ]] && bg+=(--check)
  # --all and --since may touch any package: all of buildgen's files.
  if [[ $all -eq 0 && $since -eq 0 ]]; then
    for d in ${dirs[@]+"${dirs[@]}"}; do bg+=("$ROOT/${d#"$ROOT"/}"); done
  fi
  (cd "$ROOT/tool/mcgen" && "${DART[@]}" run bin/mcgen.dart "${bg[@]}") || rc=$?
  if [[ $rc -ne 0 && $check -eq 1 ]]; then
    echo "tool/gen.sh: a BUILD file buildgen owns is stale; run tool/gen.sh ${dirs[*]+"${dirs[*]}"} (it runs mcgen buildgen)" >&2
  fi
fi
exit $rc
