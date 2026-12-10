# U-0005: no opt-out from gen-l10n in the build

## Filing

- **Filed:** 2026-12-10 as https://github.com/Mivr/ai_rules_dart/issues/192 ; the exact text is `filed.md` in this folder (it differs from `issue.md` by the timed numbers, the release check and the attached script).

- **Title:** An `l10n.yaml` always means gen-l10n in the build; committed generated files cannot be used instead
- **Target:** https://github.com/Mivr/ai_rules_dart (issues and pull requests; the repository holds both `rules_dart/` and `rules_flutter/`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archives and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_flutter` |
| Base | `rules_flutter-v0.49.0`, `rules_dart-v0.44.0` |
| Kind / severity | feature request, S4 |
| Found by | plan 06 delta row 3, T-0091 Verifier D1; still holds at v0.49.0 (T-0093, `evidence/T-0093/upstream/candidates_at_target.txt`); standalone repro T-0095 |
| Patch | none (the shape of the opt-out is upstream's choice) |
| Status | **Issue draft** with a standalone repro (an implicit `_gen_l10n`, 1 `FlutterGenL10n`, the committed generated files dropped from `srcs`). Nothing is filed (Q-013) |
| Our workaround | no `l10n.yaml` beside committed l10n output (ADR-0019; `tool/gen` passes the options as flags); CI gate 13 |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).
