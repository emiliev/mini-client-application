#!/bin/bash
# tool/test/dart_matches_flutter_test.sh: tests for tool/checks/lib/dart_matches_flutter.py (T-0093, F-0093).
# Synthetic MODULE.bazel texts and version files; no Bazel, no network.
#   tool/test/dart_matches_flutter_test.sh
set -uo pipefail
REPO="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
LIB="$REPO/tool/checks/lib/dart_matches_flutter.py"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { echo "PASS $1"; pass=$((pass+1)); }
bad() { echo "FAIL $1${2:+: $2}"; fail=$((fail+1)); }
module() {  # module <file> <dart pin or "">
  {
    echo 'dart = use_extension("@rules_dart//dart:extensions.bzl", "dart")'
    echo '# dart.toolchain(dart_version = "9.9.9")   a comment is not a pin'
    [[ -z "$2" ]] || echo "dart.toolchain(dart_version = \"$2\")"
    echo 'flutter = use_extension("@rules_flutter//flutter:extensions.bzl", "flutter")'
    echo 'flutter.toolchain(flutter_version = "3.47.7")'
  } > "$1"
}
printf '3.13.5\n' > "$TMP/flutter-dart"
printf '3.13.5\n' > "$TMP/dart-3.13.5"
printf '3.14.2\n' > "$TMP/dart-3.14.2"
run() { out="$(python3 -I "$LIB" "$@" 2>&1)"; r=$?; }

module "$TMP/pinned" 3.13.5
run "$TMP/pinned" "$TMP/dart-3.13.5" "$TMP/flutter-dart"
if [[ $r -eq 0 && "$out" == *"Dart matches Flutter: yes (3.13.5)"* && "$out" == *"flutter_version: 3.47.7"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_pinned_and_equal_passes
else bad T-0093-AC3_dart_matches_flutter_pinned_and_equal_passes "r=$r $out"; fi

module "$TMP/nopin" ""
run "$TMP/nopin" "$TMP/dart-3.13.5" "$TMP/flutter-dart"
if [[ $r -eq 0 && "$out" == *"dart_version: (none: rules_dart's default)"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_no_pin_but_equal_default_passes
else bad T-0093-AC3_dart_matches_flutter_no_pin_but_equal_default_passes "r=$r $out"; fi

# A Flutter bump that leaves rules_dart on its default (3.14.2): fails, naming both versions and the fix.
run "$TMP/nopin" "$TMP/dart-3.14.2" "$TMP/flutter-dart"
if [[ $r -ne 0 && "$out" == *"MISMATCH rules_dart's Dart SDK 3.14.2 != Flutter 3.47.7's Dart 3.13.5"* \
      && "$out" == *'dart.toolchain(dart_version = "3.13.5")'* ]]; then
  ok T-0093-AC3_dart_matches_flutter_rejects_default_drift_naming_versions
else bad T-0093-AC3_dart_matches_flutter_rejects_default_drift_naming_versions "r=$r $out"; fi

# A stale pin after a Flutter bump (the Flutter SDK now bundles 3.14.2).
module "$TMP/stale" 3.13.5
run "$TMP/stale" "$TMP/dart-3.13.5" "$TMP/dart-3.14.2"
if [[ $r -ne 0 && "$out" == *"MISMATCH MODULE.bazel dart_version 3.13.5 != Flutter 3.47.7's Dart 3.14.2"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_rejects_stale_pin
else bad T-0093-AC3_dart_matches_flutter_rejects_stale_pin "r=$r $out"; fi

# The pin and the resolved SDK disagree (e.g. a second dart.toolchain call from another module wins).
module "$TMP/pinned2" 3.13.5
run "$TMP/pinned2" "$TMP/dart-3.14.2" "$TMP/dart-3.14.2"
if [[ $r -ne 0 && "$out" == *"MISMATCH MODULE.bazel dart_version 3.13.5, but rules_dart resolved Dart 3.14.2"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_rejects_pin_not_applied
else bad T-0093-AC3_dart_matches_flutter_rejects_pin_not_applied "r=$r $out"; fi

# Two pins in MODULE.bazel.
{ cat "$TMP/pinned"; echo 'dart.toolchain(dart_version = "3.13.5")'; } > "$TMP/twice"
run "$TMP/twice" "$TMP/dart-3.13.5" "$TMP/flutter-dart"
if [[ $r -ne 0 && "$out" == *"has 2 dart.toolchain(dart_version = ...) calls"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_rejects_two_pins
else bad T-0093-AC3_dart_matches_flutter_rejects_two_pins "r=$r $out"; fi

# A missing version file (an SDK layout change) fails instead of passing silently.
run "$TMP/pinned" "$TMP/dart-3.13.5" "$TMP/missing"
if [[ $r -ne 0 && "$out" == *"dart-sdk/version was not found"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_rejects_missing_flutter_version
else bad T-0093-AC3_dart_matches_flutter_rejects_missing_flutter_version "r=$r $out"; fi
run "$TMP/pinned" "$TMP/missing" "$TMP/flutter-dart"
if [[ $r -ne 0 && "$out" == *"rules_dart's Dart SDK version was not found"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_rejects_missing_dart_version
else bad T-0093-AC3_dart_matches_flutter_rejects_missing_dart_version "r=$r $out"; fi

# The real MODULE.bazel parses: one Dart pin, one Flutter pin.
run "$REPO/MODULE.bazel" "$TMP/flutter-dart" "$TMP/flutter-dart"
if [[ "$out" == *"flutter_version: 3."* && "$out" != *"calls; keep one"* ]]; then
  ok T-0093-AC3_dart_matches_flutter_parses_real_module
else bad T-0093-AC3_dart_matches_flutter_parses_real_module "r=$r $out"; fi

echo "passed $pass, failed $fail"
[[ $fail -eq 0 ]]
