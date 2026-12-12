# U-0013: `dart_analyze` ignores `exclude:` that comes through an included options file

## Filing
- **Filed:** 2026-12-12 by the TL as https://github.com/Mivr/ai_rules_dart/issues/238 ; the exact text is `filed.md` in this folder (`issue.md` with a "checked on" footer and the attached script).
- **Title:** `dart_analyze` ignores `analyzer: exclude:` that comes from an included options file
- **Target:** https://github.com/Mivr/ai_rules_dart (issues; module `rules_dart`)
- **Pull request:** no (an issue only).
- **Body:** `issue.md` as it stands; attach `repro/run.sh` (it fetches the release archive and needs no file of ours).

| | |
|---|---|
| Upstream | Mivr/ai_rules_dart, module `rules_dart` |
| Base | `rules_dart-v0.44.0` (not re-checked on `main`: the analyze changes after the release do not touch `stage_config_project`'s excludes) |
| Kind / severity | parity bug: a diagnostic the stock analyzer does not report. S3 |
| Found by | T-0097 parity check (seed S14, follow-up F04): a lint in a committed `*.g.dart`, excluded by `package:mc_analysis/analysis_options.yaml`, is reported by the lint build only |
| Effect here | none today (our generated parts are lint-clean); a generator update that emits a lint would fail CI gate 3 while `flutter analyze` and the IDE stay quiet |
| Status | **Issue draft** with a standalone repro, run on 2026-12-12 (reproduces). Filed 2026-12-12 as #238 |

Files: [`issue.md`](issue.md), [`repro/run.sh`](repro/run.sh).
