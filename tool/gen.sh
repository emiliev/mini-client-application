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

exec "${DART[@]}" --packages="$ROOT/tool/gen/.dart_tool/package_config.json" "$ROOT/tool/gen/bin/gen.dart" "$@"
