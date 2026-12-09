# U-0006: on macOS arm64, Dart 3.14's `dartaotruntime` is killed by the rules' ELF AOT snapshots (the pub scanner and the prebuilt tools)

## Filing

- **Title:** On macOS arm64, Dart 3.14.2's `dartaotruntime` is killed loading the rules' AOT snapshots, so builds and pub fetches fail with the default SDK
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart (`rules_dart`) |
| Base | `rules_dart-v0.44.0` (`5bdd71e4`), `rules_flutter-v0.49.0` (`234c191a`) |
| Kind / severity | Bug / S1 on an affected host: no pub package can be fetched, so nothing builds |
| Found by | T-0093 ([F-0093](../../findings/F-0093-rules-bump-0-44-macos-tools.md)) |
| Status | Draft issue (nothing is filed, D12, Q-013). Workaround in mini-client: `dart.toolchain(dart_version = "3.13.5")` and `--repo_env=RULES_DART_TOOLS=source` |

Files: [`issue.md`](issue.md) (the issue text). Evidence: `documents/evidence/T-0093/upstream/u0006_macos_scanner_killed.txt`.

The numbers U-0004 and U-0005 are left for the two candidates in the index (asset loss without a library's own pubspec; no opt-out from `l10n.yaml`); the TL may renumber.
