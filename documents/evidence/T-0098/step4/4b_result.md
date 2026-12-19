# T-0098 experiment 4b: no `dart.toolchain(dart_version = "3.13.5")` (on top of 4a, `87bad176`)

Tree: `87bad176` with the two `dart` extension lines removed from `MODULE.bazel` (rules_dart then takes its
default, Dart 3.14.4). Fresh output base, `--repo_contents_cache=`.

| Check | Result | Log |
|---|---|---|
| `build //utility/mc_prelude:all` (fresh) | rc 0, every pub fetch passed | `4b_prelude_fresh.log` |
| `test --config=ci //...` | 504 of 504 pass; 157 executed (the `dart_test` targets), 347 from cache | `4b_test_all.log` |
| `build --config=ci --config=lint //...` | rc 0 | `4b_lint_all.log` |
| CI gate 14, `tool/checks/T-0093-AC3_dart_matches_flutter.sh` | **FAIL**: rules_dart's SDK 3.14.4 != Flutter 3.47.7's Dart 3.13.5 | `4b_gate14.md` |

**Why 157 tests ran again, and what the pin still does.** `aquery 'deps(//utility/mc_storage:file_store_test)'`
with and without the pin: identical command lines and inputs; only 12 "Creating source manifest" actions have
other keys (the runfiles repository mapping changes when the root module stops using the `dart` extension).
Both graphs read the same SDK repositories: `flutter_darwin-arm64` (Flutter's Dart 3.13.5),
`dart_module_compiler_3_13_5`, and the prebuilt `rules_dart_tools_3_14_4_macos-arm64` (its `test_runner` exe,
used since 4a whatever the pin). No action of that closure reads rules_dart's own SDK repository; on the 4b
output base it was not fetched until gate 14 asked for it. Since 4a the pub scanner is the prebuilt 3.14.4
one whatever the pin, too.

**Result: reverted (gate 14 fails).** The build no longer needs the pin: nothing is killed on macOS, and every
build action uses Flutter's Dart with or without it. But gate 14 checks exactly that rules_dart's resolved SDK
equals Flutter's Dart and the pin, and its stated reason (the pub scanner must run on the build's Dart) stopped
being true with 4a. Keeping the pin keeps gate 14 green and unchanged. Proposed to the TL (not done: it changes
a gate): make gate 14 check what the build uses (the `dart_module_compiler_<version>` repository the Dart
actions read equals the Flutter SDK's `dart-sdk/version`), then drop the pin.
