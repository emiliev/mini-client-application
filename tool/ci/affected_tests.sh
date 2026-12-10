#!/bin/bash
# tool/ci/affected_tests.sh: the test targets a change can affect (T-0094, AC6).
#
#   tool/ci/affected_tests.sh [<base ref>] [--run] [--explain] [--kind tests|all|app] [--query-arg OPT]...
#                             [-- <bazel test args>]
#
# Prints the test targets in the reverse dependency closure of the files changed since
# <base ref> (default origin/main; working-tree changes included), one per line, or `//...` when a
# change can affect the build graph itself (MODULE.bazel, .bazelrc, *.bzl, the lock files...).
# With --run, runs them: `tool/bazelw test <targets> <bazel test args>`; nothing to run is exit 0.
# The set is Bazel's floor (what a warm `bazel test //...` could re-run), never smaller.
# --kind all prints every rule target of the closure (the lint gate); --kind app prints what of the change lies in
# the simulator app's closure (nothing: the app build can be skipped). `manual` targets are never printed.
# Logic and rules: tool/perf/affected.py. MC_BAZEL_STARTUP holds Bazel startup options, split on spaces as in
# tool/ci/ci.sh (an own output base, more options); the query runs on that same server. --query-arg adds an
# option to the query (ci.sh passes its cache flags).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
base="origin/main"
run=0
explain=()
extra=()
kind=tests
qargs=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --run) run=1; shift ;;
    --explain) explain=(--explain); shift ;;
    --kind) kind="${2:?--kind needs tests, all or app}"; shift 2 ;;
    --query-arg) qargs+=("--query-arg=${2:?--query-arg needs an option}"); shift 2 ;;
    --) shift; extra=("$@"); break ;;
    -*) echo "affected_tests.sh: unknown option $1" >&2; exit 2 ;;
    *) base="$1"; shift ;;
  esac
done

read -r -a words <<< "${MC_BAZEL_STARTUP:-}"
startup=()
for w in ${words[@]+"${words[@]}"}; do startup+=("--bazel-startup=$w"); done

targets="$(python3 -I "$ROOT/tool/perf/affected.py" --base "$base" --kind "$kind" ${explain[@]+"${explain[@]}"} \
  ${startup[@]+"${startup[@]}"} ${qargs[@]+"${qargs[@]}"})"
if [[ $run == 0 ]]; then
  [[ -n "$targets" ]] && printf '%s\n' "$targets"
  exit 0
fi
if [[ -z "$targets" ]]; then
  echo "affected_tests.sh: no test target is affected" >&2
  exit 0
fi
bz=("$ROOT/tool/bazelw" ${words[@]+"${words[@]}"})
# shellcheck disable=SC2086
exec "${bz[@]}" test --lockfile_mode=error ${extra[@]+"${extra[@]}"} -- $targets
