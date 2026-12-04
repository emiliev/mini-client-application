#!/bin/bash
# T-0091-AC3: every first-party flutter_library lists its package's pubspec.yaml in `data`.
# rules_flutter >= 0.31 bundles assets and fonts from pubspecs: the app's asset tool walks the
# pubspec graph through each library's own pubspec. A library without it is silently skipped, and
# with it every asset of the packages behind it (the 72 mc_fixtures_media images, plan 06 delta 23).
# buildgen writes the attribute for generated modules; this check also covers hand-written BUILD files.
#   MC_BAZEL_STARTUP=--output_base=... tool/checks/T-0091-AC3_library_pubspec_data.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
all="$(bzw query --noshow_progress 'kind("flutter_library rule", //...)' 2>/dev/null | sort)"
with="$(bzw query --noshow_progress 'attr(data, ":pubspec[.]yaml", kind("flutter_library rule", //...))' 2>/dev/null | sort)"
missing=()
n=0
while IFS= read -r t; do
  [[ -n "$t" ]] || continue
  pkg="${t#//}"; pkg="${pkg%%:*}"
  [[ -f "$pkg/pubspec.yaml" ]] || continue
  n=$((n+1))
  grep -qxF "$t" <<< "$with" || missing+=("$t")
done <<< "$all"
report "# T-0091-AC3: flutter_library targets list their pubspec.yaml in data" "" \
  "- flutter_library targets in a package with a pubspec.yaml: $n" \
  "- without \`pubspec.yaml\` in \`data\`: ${#missing[@]}"
for t in ${missing[@]+"${missing[@]}"}; do report "  - $t"; done
[[ $n -gt 0 && ${#missing[@]} -eq 0 ]]; finish T-0091-AC3_library_pubspec_data $?
