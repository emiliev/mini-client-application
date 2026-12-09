#!/bin/bash
# tool/ci/affected_tests.sh: the test targets a change can affect (T-0094, AC6).
#
#   tool/ci/affected_tests.sh [<base ref>] [--run] [--explain] [-- <bazel test args>]
#
# Prints the test targets in the reverse dependency closure of the files changed since
# <base ref> (default origin/main; working-tree changes included), one per line, or `//...` when a
# change can affect the build graph itself (MODULE.bazel, .bazelrc, *.bzl, the lock files...).
# With --run, runs them: `tool/bazelw test <targets> <bazel test args>`; nothing to run is exit 0.
# The set is Bazel's floor (what a warm `bazel test //...` could re-run), never smaller.
# Logic and rules: tool/perf/affected.py. Set MC_BAZEL_STARTUP for an own output base.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
base="origin/main"
run=0
explain=()
extra=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --run) run=1; shift ;;
    --explain) explain=(--explain); shift ;;
    --) shift; extra=("$@"); break ;;
    -*) echo "affected_tests.sh: unknown option $1" >&2; exit 2 ;;
    *) base="$1"; shift ;;
  esac
done

startup=()
if [[ -n "${MC_BAZEL_STARTUP:-}" ]]; then
  startup=(--output-base "${MC_BAZEL_STARTUP#--output_base=}")
fi

targets="$(python3 -I "$ROOT/tool/perf/affected.py" --base "$base" ${explain[@]+"${explain[@]}"} \
  ${startup[@]+"${startup[@]}"})"
if [[ $run == 0 ]]; then
  [[ -n "$targets" ]] && printf '%s\n' "$targets"
  exit 0
fi
if [[ -z "$targets" ]]; then
  echo "affected_tests.sh: no test target is affected" >&2
  exit 0
fi
bz=("$ROOT/tool/bazelw")
[[ -n "${MC_BAZEL_STARTUP:-}" ]] && bz+=("$MC_BAZEL_STARTUP")
# shellcheck disable=SC2086
exec "${bz[@]}" test --lockfile_mode=error ${extra[@]+"${extra[@]}"} -- $targets
