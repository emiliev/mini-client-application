# T-0098 step 8: the files the Bazel analysis excludes, before (rules_dart 0.44.0) and after (1.1.0)

The #241 breaking change (rules_dart 0.45.0, our #238, U-0013): an `exclude:` that arrives through an `include:`
now applies relative to the options file that includes it, as in `dart analyze`. Our root
`analysis_options.yaml` includes `package:mc_analysis/analysis_options.yaml`, whose `exclude:` names the
committed generated code; its own `exclude:` adds `**/build/**`, `**/test/fixtures/**`, `bazel-*`, `documents/**`.

## Method (measured, not computed)
- Two private trees: `before` = `origin/main` `ba2fb237` (0.44.0 / 0.49.0 with the queue patches), `after` =
  this branch at `87bad176` (1.1.0 / 1.1.0). Each its own output base, deleted afterwards.
- Candidates: every tracked `.dart` file one of the patterns covers (`scripts/exclude_seed.py list`; `documents/`,
  `bazel-*` and the packages Bazel does not build are no candidates), 1,043 files, plus 3 control files no
  pattern covers (`utility/mc_prelude/lib/src/result.dart`, `feature/trivia/trivia_quiz/lib/src/flags/trivia_quiz_flags.dart`,
  `app/mini_client/lib/main.dart`).
- Seed: one line per file, `var mcSeed98x<hash> = mcUndefinedSeed98;`, an `undefined_identifier` **error**. A
  first round seeded an `unnecessary_new` lint instead (`lint-seed-*.tsv`), but freezed, injectable, gen-l10n and
  the generated BDD files carry `// ignore_for_file: type=lint` (some `type=warning` too), which hides a lint or a
  warning whatever `exclude:` says; an error cannot be hidden that way. Only `*.g.dart` showed through that round
  (86 of 151 before, 0 after).
- `tool/bazelw build --config=analyze --keep_going //...` on each tree (`scripts/seeded_analyze.sh`): the analysis
  only, so a seeded error breaks no kernel. A file counts as analysed when the build reports its seed.
- To re-run at the next pin move: `scripts/exclude_seed.py` (`list`, then `seed <tree> <tsv> error` on both trees,
  `scripts/seeded_analyze.sh`, then `parse <log> <tsv> <report> error`); its docstring has the steps. `error` is
  the default seed kind and the one these numbers come from; `lint` is the first round's.

## Result

| Pattern (where it is declared) | Files | Reported before (0.44.0) | Reported after (1.1.0) |
|---|---|---|---|
| `**/*.g.dart` (included ruleset) | 151 | 151 | **0** |
| `**/*.freezed.dart` (included) | 324 | 324 | **0** |
| `**/*.config.dart` (included) | 92 | 92 | **0** |
| `**/lib/src/l10n/*_l10n*.dart` (included) | 255 | 255 | **0** |
| `**/test/feature/*_test.dart` (included) | 147 | 147 | **0** |
| `**/test/fixtures/**` (root's own) | 74 | 0 | 0 |
| controls (no pattern) | 3 | 3 | 3 |

Per-file verdicts: `excluded-files-before-0.44.tsv`, `excluded-files-after-1.1.tsv` (column `reported`).
The three seeds reported after the bump: `after-controls-reported.txt`.

- **Before:** none of the included patterns was applied: the Bazel analysis checked all 969 committed generated
  files (U-0013). Only the root's own patterns applied.
- **After:** all 969 are excluded, as `dart analyze` / `flutter analyze` exclude them; nothing else changed (the
  controls are still analysed; the fixtures are excluded, or in no analysed target, on both sides).
- Consequence: an error in committed generated code is no longer reported by `--config=lint` / CI gate 3; it is
  still caught by the kernel compile of every build and test, and by `tool/gen.sh --check --all` (stale output).
  The stock analyzer never checked those files. Parity seed S14/F04 (a lint in a committed `*.g.dart`, "Bazel
  only" in T-0097) should now be "same" (see the parity run).
