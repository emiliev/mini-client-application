# U-0004: assets lost without a library's own `pubspec.yaml` in `data`

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/190 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script).

- **Title:** A `flutter_library` without its own `pubspec.yaml` in `data` silently drops the assets of every package behind it
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_flutter` |
| Base | `rules_flutter-v0.49.0`, `rules_dart-v0.44.0` |
| Kind / severity | bug, silent asset loss, S1 |
| Found by | F-0091 item 1 (T-0091: the app built green with all 72 `mc_fixtures_media` images missing); still holds at v0.49.0 (T-0093, `evidence/T-0093/upstream/candidates_at_target.txt`); standalone repro T-0095 |
| Patch | none (two possible fixes, see `issue.md`) |
| Status | **Issue draft**, candidate to file first. Standalone repro on the release tags: 1 asset bundled, then 0, the build green and no warning. Nothing is filed (Q-013) |
| Our guard | CI gate 12 (every Flutter library lists its `pubspec.yaml`) |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).
