# T-0097 step 2: stock analysis before and after the options-file deletions, the format gate, gate 6, tool/analyze.sh

`tool/analyze.sh --stock` on two clones, `be149121` (before the deletions) and HEAD (`pub get --offline` in each): **identical diagnostics** (diff exit 0), 4 each, all known (vendored flow_builder; the Bazel-generated asset):

```
   info • 'onPopInvoked' is deprecated and shouldn't be used. Override onPopInvokedWithResult instead. This feature was deprecated after v3.22.0-12.0.pre. Try replacing the use of the deprecated member with the replacement • third_party/flow_builder/lib/flow_builder.dart:212:19 • deprecated_member_use
   info • 'onPopPage' is deprecated and shouldn't be used. Use onDidRemovePage instead. This feature was deprecated after v3.16.0-17.0.pre. Try replacing the use of the deprecated member with the replacement • third_party/flow_builder/lib/flow_builder.dart:202:11 • deprecated_member_use
warning • The asset file 'assets/app_config.json' doesn't exist. Try creating the file or fixing the path to the file • app/mini_client/pubspec.yaml:62:7 • asset_does_not_exist
warning • The asset file 'assets/app_config.json' doesn't exist. Try creating the file or fixing the path to the file • app/sandbox/universe_sandbox/pubspec.yaml:40:7 • asset_does_not_exist
```

- Format gate (`tool/checks/lib/format_gate.sh`) on the HEAD clone: exit 0; `git status --porcelain` empty afterwards.
- Gate 6 (`tool/ci/ci.sh --only 6`: pub get and `dart analyze --fatal-infos` in tool/gen, tool/loc, tool/mcgen; mcgen tests, wire and buildgen checks): PASS.
- `tool/analyze.sh --base HEAD` with one `unnecessary_parenthesis` added to utility/mc_formatters/lib/src/money.dart (fresh output base, so the time is a cold build), exit 1:

```
Analyzing 242 affected target(s) ...
utility/mc_formatters/lib/src/money.dart:60:23  info  unnecessary_parenthesis  Unnecessary use of parentheses. Try removing the parentheses.
1 issue(s) in 242 affected target(s): 0 error(s), 0 warning(s), 1 info(s), 0 file(s) to format.
```

- After the revert: "No target is affected by the change since the merge base with HEAD: nothing to analyze." (exit 0).
