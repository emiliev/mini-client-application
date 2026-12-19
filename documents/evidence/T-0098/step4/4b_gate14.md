# T-0093-AC3: rules_dart's Dart is the pinned Flutter's Dart (F-0093)

- Dart SDK repository: `@@ai_rules_dart++dart+dart_macos-arm64`
- Flutter SDK repository: `@@ai_rules_flutter++flutter+flutter_darwin-arm64`

- MODULE.bazel flutter_version: 3.47.7
- MODULE.bazel dart_version: (none: rules_dart's default)
- rules_dart's Dart SDK for the host: 3.14.4
- the Flutter SDK's bundled Dart (dart-sdk/version): 3.13.5
- MISMATCH rules_dart's Dart SDK 3.14.4 != Flutter 3.47.7's Dart 3.13.5: rules_dart's tools (the pub scanner) would run on another Dart than the build; set dart.toolchain(dart_version = "3.13.5") in MODULE.bazel
- Dart matches Flutter: NO, 1 problem(s)

**FAIL T-0093-AC3_dart_matches_flutter**
