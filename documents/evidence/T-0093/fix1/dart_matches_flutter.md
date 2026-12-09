# T-0093-AC3: Dart matches Flutter's Dart (fix round item 5)

## tool/test/dart_matches_flutter_test.sh
```
PASS T-0093-AC3_dart_matches_flutter_pinned_and_equal_passes
PASS T-0093-AC3_dart_matches_flutter_no_pin_but_equal_default_passes
PASS T-0093-AC3_dart_matches_flutter_rejects_default_drift_naming_versions
PASS T-0093-AC3_dart_matches_flutter_rejects_stale_pin
PASS T-0093-AC3_dart_matches_flutter_rejects_pin_not_applied
PASS T-0093-AC3_dart_matches_flutter_rejects_two_pins
PASS T-0093-AC3_dart_matches_flutter_rejects_missing_flutter_version
PASS T-0093-AC3_dart_matches_flutter_rejects_missing_dart_version
PASS T-0093-AC3_dart_matches_flutter_parses_real_module
passed 9, failed 0
exit=0
```

## tool/ci/ci.sh --only 14 (MC_BAZEL_STARTUP=--output_base=/tmp/mc-ob-T-0093-<name>)
```
===== [14/14] Dart matches Flutter's Dart =====
# T-0093-AC3: rules_dart's Dart is the pinned Flutter's Dart (F-0093)

- Dart SDK repository: `@@ai_rules_dart++dart+dart_macos-arm64`
- Flutter SDK repository: `@@ai_rules_flutter++flutter+flutter_darwin-arm64`

- MODULE.bazel flutter_version: 3.47.7
- MODULE.bazel dart_version: 3.13.5
- rules_dart's Dart SDK for the host: 3.13.5
- the Flutter SDK's bundled Dart (dart-sdk/version): 3.13.5
- Dart matches Flutter: yes (3.13.5)

**PASS T-0093-AC3_dart_matches_flutter**
===== PASS [14] Dart matches Flutter's Dart (2s) =====
| # | Gate | Result | Seconds |
|---|---|---|---|
| 14 | Dart matches Flutter's Dart | PASS | 2 |
| | total | PASS | 2 |
exit=0
```

## Negative control: the real SDK version files, MODULE.bazel copied with dart_version 3.14.2
```
MODULE.bazel flutter_version: 3.47.7
MODULE.bazel dart_version: 3.14.2
rules_dart's Dart SDK for the host: 3.13.5
the Flutter SDK's bundled Dart (dart-sdk/version): 3.13.5
MISMATCH MODULE.bazel dart_version 3.14.2 != Flutter 3.47.7's Dart 3.13.5
MISMATCH MODULE.bazel dart_version 3.14.2, but rules_dart resolved Dart 3.13.5
Dart matches Flutter: NO, 2 problem(s)
exit=1
```

## git status --porcelain after (MODULE.bazel.lock unchanged by the comments)
```
```
