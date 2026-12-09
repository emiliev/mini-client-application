#!/bin/bash
# Evidence for item 5: the Dart-matches-Flutter check, its unit tests, gate 14 via ci.sh, and a negative
# control against the real SDK version files (a copy of MODULE.bazel with a stale pin).
W=${MC_WORKTREE:?}
OB=/tmp/mc-ob-T-0093-eng
O=$W/documents/evidence/T-0093/fix1/dart_matches_flutter.md
cd "$W" || exit 1
t="$(mktemp -d)"
{
  echo "# T-0093-AC3: Dart matches Flutter's Dart (fix round item 5)"
  echo
  echo "## tool/test/dart_matches_flutter_test.sh"
  echo '```'
  tool/test/dart_matches_flutter_test.sh; echo "exit=$?"
  echo '```'
  echo
  echo "## tool/ci/ci.sh --only 14 (MC_BAZEL_STARTUP=--output_base=/tmp/mc-ob-T-0093-<name>)"
  echo '```'
  MC_BAZEL_STARTUP="--output_base=$OB" MC_CI_LOG_DIR="$t/ci" tool/ci/ci.sh --only 14 2>&1 | grep -v '^ci.sh: repo' | grep -v '::'
  echo "exit=${PIPESTATUS[0]}"
  echo '```'
  echo
  echo "## Negative control: the real SDK version files, MODULE.bazel copied with dart_version 3.14.2"
  sed 's/dart_version = "3.13.5"/dart_version = "3.14.2"/' MODULE.bazel > "$t/MODULE.bazel"
  echo '```'
  python3 -I tool/checks/lib/dart_matches_flutter.py "$t/MODULE.bazel" \
    "$OB/external/ai_rules_dart++dart+dart_macos-arm64/version" \
    "$OB/external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/version"
  echo "exit=$?"
  echo '```'
  echo
  echo "## git status --porcelain after (MODULE.bazel.lock unchanged by the comments)"
  echo '```'
  git status --porcelain -- MODULE.bazel.lock
  echo '```'
} > "$O" 2>&1
rm -rf "$t"
cat "$O"
