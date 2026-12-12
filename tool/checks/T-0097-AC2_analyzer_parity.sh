#!/bin/bash
# T-0097-AC2: is the Bazel analyzer the same check as the stock one? Seeds diagnostics on a private
# clone and lists, for each, what `fvm flutter analyze` and `tool/bazelw build --config=lint` report;
# then every diagnostic outside the seeds that only one of them reports, with its cause; then the
# exit codes with one info-level lint. Logic and seeds: tool/perf/analyzer_parity.py.
#
#   tool/checks/T-0097-AC2_analyzer_parity.sh [--ref REF] [--out FILE.md] [--json FILE.json] [--keep-logs DIR]
#
# Untimed (it holds /tmp/mc-perf.lock shared, so it never starts inside a timed window). The clone
# (/tmp/mc-T-0097-parity-*), its output base (/tmp/mc-ob-T-0097-engineer-parity-*) and its Bazel
# server are removed whatever happens. A clean lint build of //... runs twice (baseline and seeded,
# the second incremental): about 20 to 40 minutes on a quiet machine.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
exec python3 -I "$REPO/tool/perf/analyzer_parity.py" run "$@"
