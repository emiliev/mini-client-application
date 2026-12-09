#!/bin/bash
# T-0093-AC3 (F-0093): rules_dart's own Dart SDK is the Dart inside the pinned Flutter SDK. Every build
# action (Dart and Flutter targets, the analyzer, the formatter) runs on the Flutter SDK's Dart; rules_dart's
# SDK is the host SDK of its repository-phase tools (the pub archive scanner) and of their source builds.
# MODULE.bazel pins it by hand (`dart.toolchain(dart_version = ...)`, the U-0006 workaround: the default,
# 3.14.2, is killed on macOS). A Flutter bump that does not move the pin would leave two Dart versions in
# the build (and, unpinned, the killed one). Fails, naming the versions, when:
#   - the host Dart SDK repository rules_dart's toolchains resolve (its `version` file) differs from the
#     host Flutter SDK's `dart-sdk/version`; or
#   - MODULE.bazel's `dart_version` pin, if any, differs from either.
# The repositories are found through Bazel's repository mappings (root -> rules_dart -> dart_toolchains ->
# dart_<host>; root -> flutter_toolchains -> flutter_<host>) and fetched, never built. No generator,
# no build action. Verdict: tool/checks/lib/dart_matches_flutter.py (tests:
# tool/test/dart_matches_flutter_test.sh). A CI gate and a TL merge gate.
#   MC_BAZEL_STARTUP=--output_base=... tool/checks/T-0093-AC3_dart_matches_flutter.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
LIB="$REPO/tool/checks/lib/dart_matches_flutter.py"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
rc=0
report "# T-0093-AC3: rules_dart's Dart is the pinned Flutter's Dart (F-0093)" ""
fail() { report "$@" ""; finish T-0093-AC3_dart_matches_flutter 1; }

case "$(uname -s)-$(uname -m)" in
  Darwin-arm64)  dart_host=macos-arm64;  flutter_host=darwin-arm64 ;;
  Darwin-x86_64) dart_host=macos-x64;    flutter_host=darwin-x64 ;;
  Linux-x86_64)  dart_host=linux-x64;    flutter_host=linux-x64 ;;
  Linux-aarch64) dart_host=linux-arm64;  flutter_host=linux-arm64 ;;
  *) fail "Unknown host $(uname -s)-$(uname -m): add it to the host table of this script." ;;
esac

mapping() {  # mapping <canonical repo ("" = root)> <apparent name>: the canonical name it maps to
  bzw mod dump_repo_mapping "$1" 2> "$tmp/err" \
    | python3 -I -c 'import json, sys; print(json.load(sys.stdin).get(sys.argv[1], ""))' "$2"
}
need() {  # need <value> <what>
  [[ -n "$1" ]] || fail "Could not resolve $2 through the repository mappings. Bazel's stderr:" '```' "$(cat "$tmp/err")" '```'
}
rules_dart="$(mapping "" rules_dart)";                         need "$rules_dart" "@rules_dart"
dart_tcs="$(mapping "$rules_dart" dart_toolchains)";           need "$dart_tcs" "rules_dart's @dart_toolchains"
dart_repo="$(mapping "$dart_tcs" "dart_$dart_host")";          need "$dart_repo" "@dart_$dart_host"
flutter_tcs="$(mapping "" flutter_toolchains)";                need "$flutter_tcs" "@flutter_toolchains"
flutter_repo="$(mapping "$flutter_tcs" "flutter_$flutter_host")"; need "$flutter_repo" "@flutter_$flutter_host"

if ! bzw fetch --noshow_progress "--repo=@@$dart_repo" "--repo=@@$flutter_repo" > "$tmp/fetch" 2>&1; then
  fail "Fetching @@$dart_repo and @@$flutter_repo failed:" '```' "$(tail -20 "$tmp/fetch")" '```'
fi
ob="$(bzw info output_base 2>/dev/null)"
need "$ob" "the output base (bazel info output_base)"
report "- Dart SDK repository: \`@@$dart_repo\`" "- Flutter SDK repository: \`@@$flutter_repo\`" ""
python3 -I "$LIB" "$REPO/MODULE.bazel" "$ob/external/$dart_repo/version" "$ob/external/$flutter_repo/dart-sdk/version" \
  > "$tmp/out" 2>&1 || rc=1
while IFS= read -r l; do report "- $l"; done < "$tmp/out"
finish T-0093-AC3_dart_matches_flutter "$rc"
