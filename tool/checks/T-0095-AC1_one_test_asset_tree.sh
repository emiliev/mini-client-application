#!/bin/bash
# T-0095-AC1 (U-0007, queue patch ai_rules_flutter/0001): every test that bundles nothing of its own runs
# with the one shared asset tree `//:test_assets`, which `.bazelrc` names in
# `--@rules_flutter//flutter:test_assets`. An aquery of `deps(tests(//...))`:
#   - exactly 1 `FlutterAssets` action, owned by `//:test_assets`, and none owned by a test;
#   - negative control: the same aquery with the flag reset to its default
#     (`@rules_flutter//flutter/private:no_test_assets`) on the command line gives one `FlutterAssets`
#     per Flutter test, as many as there are `flutter_test` targets, and more than 1.
# Fails, naming the owners, when the shared tree is not used (the flag line or the target dropped, or a
# test that gained a pubspec without saying so), or when the control shows the check cannot see bundles.
# Analysis only: no action runs. The control changes a build option, so it costs a second analysis
# of the test graph on that server.
#   MC_BAZEL_STARTUP=--output_base=... tool/checks/T-0095-AC1_one_test_asset_tree.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
report "# T-0095-AC1: one test asset tree (queue patch ai_rules_flutter/0001)" ""
fail() { report "$@" ""; finish T-0095-AC1_one_test_asset_tree 1; }

owners() {  # owners <out file> [bazel flags...]: the target of every FlutterAssets in the test graph
  local out="$1"; shift
  bzw aquery --lockfile_mode=error "$@" 'mnemonic("FlutterAssets", deps(tests(//...)))' --output=text \
    > "$tmp/aq.txt" 2> "$tmp/err" || fail "aquery failed:" '```' "$(tail -20 "$tmp/err")" '```'
  sed -n 's/^  Target: //p' "$tmp/aq.txt" | sort > "$out"
}
flutter_tests="$(bzw query --lockfile_mode=error 'kind("flutter_test rule", tests(//...))' 2> "$tmp/err" | grep -c .)"
[[ "$flutter_tests" -gt 0 ]] || fail "Found no flutter_test targets:" '```' "$(tail -20 "$tmp/err")" '```'

owners "$tmp/on.txt"
n_on=$(grep -c . "$tmp/on.txt")
report "- flutter_test targets: $flutter_tests"
report "- FlutterAssets in \`deps(tests(//...))\`, as configured: $n_on ($(tr '\n' ' ' < "$tmp/on.txt"))"
if [[ "$n_on" != 1 || "$(cat "$tmp/on.txt")" != "//:test_assets" ]]; then
  fail "Expected exactly one FlutterAssets, owned by //:test_assets. Owners (first 20):" '```' "$(head -20 "$tmp/on.txt")" '```'
fi

owners "$tmp/off.txt" --@rules_flutter//flutter:test_assets=@rules_flutter//flutter/private:no_test_assets
n_off=$(grep -c . "$tmp/off.txt")
report "- negative control, the flag at its default: $n_off FlutterAssets"
if [[ "$n_off" -le 1 || "$n_off" != "$flutter_tests" ]] || grep -qx '//:test_assets' "$tmp/off.txt"; then
  fail "The control should give one FlutterAssets per flutter_test ($flutter_tests) and none for //:test_assets; it gave $n_off."
fi
finish T-0095-AC1_one_test_asset_tree 0
