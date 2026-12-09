"""T-0093: upstream index, U-0001 README, ADR-0020 target line (run from the repo root)."""
import re

p = 'documents/upstream/README.md'
s = open(p).read()
row = [l for l in s.split('\n') if l.startswith('| [U-0001]')][0]
cells = row.split(' | ')
status_i = 3
cells[status_i] = ('**Still open on `rules_dart-v0.44.0`** (T-0093, `repro/run_v044.sh`: each body edit re-runs both '
                   'generator actions, the pure-Dart control included); first seen on v0.38.0 (T-0091)')
s = s.replace(row, ' | '.join(cells))
u3 = [l for l in s.split('\n') if l.startswith('| [U-0003]')][0]
s = s.replace(u3, u3 + '\n| [U-0006](U-0006-macos-aot-elf-snapshots-killed/) | Mivr/ai_rules_dart: on macOS arm64, Dart 3.14\'s '
              '`dartaotruntime` is SIGKILLed by the rules\' ELF AOT snapshots (the pub scanner, the prebuilt tools), so no pub '
              'package can be fetched with the default SDK | none (workaround: `dart.toolchain(dart_version = "3.13.5")` and '
              '`--repo_env=RULES_DART_TOOLS=source`) | Draft issue | T-0093 (F-0093) |')
s = s.replace('## Candidates not drafted yet (2026-12-04)', '## Candidates not drafted yet (2026-12-04; re-checked at rules_dart-v0.44.0 / rules_flutter-v0.49.0 in T-0093)')
asset = [l for l in s.split('\n') if l.startswith('| A `flutter_library` that does not list its own `pubspec.yaml`')][0]
s = s.replace(asset, asset.rstrip(' |') + ' **Still holds at v0.49.0** (T-0093: `app_core` without its pubspec in `data` drops all 72 `mc_fixtures_media` files, with 0 errors and 0 warnings; `evidence/T-0093/upstream/candidates_at_target.txt`) |' if asset.endswith('|') else asset)
l10n = [l for l in s.split('\n') if l.startswith('| An `l10n.yaml` makes the rules generate l10n')][0]
s = s.replace(l10n, l10n.replace('| Draft |', '| Draft. **Still holds at v0.49.0** (T-0093: an `l10n.yaml` creates `_gen_l10n` and a `FlutterGenL10n` action; no opt-out in the source) |'))
s = s.replace('Before filing anything, re-check against the newest upstream releases: `rules_dart-v0.39.0` and `rules_flutter-v0.43.0` already existed on 2026-12-04.',
              'Before filing anything, re-check against the newest upstream releases (T-0093 checked `rules_dart-v0.44.0` and `rules_flutter-v0.49.0`, 2026-12-08).')
open(p, 'w').write(s)

p = 'documents/upstream/U-0001-codegen-flutter-closure-reads-sources/README.md'
s = open(p).read()
anchor = [l for l in s.split('\n') if l.startswith('| Against rules_dart-v0.38.0 (T-0091)')][0]
s = s.replace(anchor, anchor + '\n| Against rules_dart-v0.44.0 (T-0093) | **Still open, unchanged.** [`repro/run_v044.sh`](repro/run_v044.sh): every body-only edit in `core` re-runs both `DartBuildRunner` actions (`documents/evidence/T-0093/upstream/u0001_run_v044.txt`). The repro needs the two U-0006 settings on macOS |')
open(p, 'w').write(s)

p = 'documents/adr/0020-rules-monorepo-release-pins.md'
s = open(p).read()
a = 'The archive form worked; the `git_override(strip_prefix)` fallback was not needed.'
assert a in s
s = s.replace(a, a + ' **Moved in T-0093 (2026-12-09) to `rules_dart-v0.44.0` (`5bdd71e4`) and `rules_flutter-v0.49.0` (`234c191a`)**, same form, with two settings these releases need on macOS: the default Dart SDK pinned to 3.13.5 and `--repo_env=RULES_DART_TOOLS=source` (F-0093, U-0006).')
open(p, 'w').write(s)
print('ok')
