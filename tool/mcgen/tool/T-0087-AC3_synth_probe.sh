#!/bin/bash
# T-0087-AC3: the part 1 proof. In a throwaway copy of the checkout (never the
# checkout itself), one synthesised module per archetype goes through the
# whole wave (tool/mcgen/tool/wave.sh --copy --app): `mcgen spec synth`,
# `mcgen gen` with its analysis, `mcgen wire`, `mcgen buildgen`, the lint
# build and the tests under Bazel, the sim app build and //app/... (the
# catalogue screen opens every wired flow), and the idempotence checks. The
# interactive skeleton is synthesised too and reported as needing hand work.
#   tool/mcgen/tool/T-0087-AC3_synth_probe.sh [--out FILE]
#
#   LD teams_list, SC teams_details, SR creators_search, FW help_contact,
#   DB profile_overview, ST settings_privacy; IX characters_compare (spec
#   only). One settings module only: //app/mini_client:catalogue_test finds
#   an unwired flow's reason by its text, and two unwired flows of one
#   archetype share it (F-0087 section 3.10). settings_accessibility, the
#   choices kind, is in T-0087-AC2 and F-0087's evidence.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "$DIR/wave.sh" --copy --app --output-base "${MC_OUTPUT_BASE:-/tmp/mc-ob-T-0087-ac3}" "$@" \
  teams_list teams_details creators_search help_contact profile_overview \
  settings_privacy characters_compare
