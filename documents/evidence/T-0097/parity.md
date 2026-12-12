# T-0097-AC2: analyzer parity, stock `flutter analyze` against the Bazel lint build

Clone of `2f5c6e5c` (`2f5c6e5cb4`); Flutter 3.47.7, Dart 3.13.5; rules `rules_dart-v0.44.0, rules_flutter-v0.49.0`.

## Seeds

| Seed | What | Where | Location | Expected | Stock reports | Bazel reports | Verdict |
|---|---|---|---|---|---|---|---|
| S01 | error (undefined function) | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:57` | undefined_function | undefined_function | undefined_function | same |
| S02 | error demoted to warning by `errors:` (invalid_assignment) | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:62` | invalid_assignment | invalid_assignment | invalid_assignment | same |
| S03 | warning (unused local variable) | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:68` | unused_local_variable | unused_local_variable | unused_local_variable | same |
| S04 | lint from analysis_options.yaml, plus strict-inference | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:73` | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | same |
| S05 | info: deprecated member of the same package | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:76` | deprecated_member_use_from_same_package | none | none | same (none) |
| S06 | unused import | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:1` | unused_import | none | none | same (none) |
| S07 | lint suppressed by `// ignore:` | library | `feature/trivia/trivia_quiz/lib/src/domain/engine/scoring.dart:82` | none | none | none | same (none) |
| S08 | info: deprecated member of another first-party package (declaration) | library | `utility/mc_ds_charts/lib/mc_ds_charts.dart:29` | none | none | none | same (none) |
| S09 | info: deprecated member of another first-party package (use) | library | `feature/trivia/trivia_quiz/lib/src/presentation/widget/trivia_common.dart:45` | deprecated_member_use | deprecated_member_use | deprecated_member_use | same |
| S09i | the import S09 needs | library | `feature/trivia/trivia_quiz/lib/src/presentation/widget/trivia_common.dart:3` | none | none | none | same (none) |
| S10 | info: deprecated member of the Flutter SDK (`Color.value`) | library | `feature/trivia/trivia_quiz/lib/src/presentation/widget/trivia_common.dart:48` | deprecated_member_use | deprecated_member_use | deprecated_member_use | same |
| S11 | lint in a test | test | `utility/mc_formatters/test/formatters_test.dart:96` | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | same |
| S12 | error in a test | test | `utility/mc_formatters/test/formatters_test.dart:99` | undefined_function | undefined_function | undefined_function | same |
| S13 | warning in a test | test | `utility/mc_formatters/test/formatters_test.dart:104` | unused_local_variable | unused_local_variable | unused_local_variable | same |
| S14 | lint in committed generated code (`*.g.dart`, excluded by the options) | generated | `feature/trivia/trivia_quiz/lib/src/domain/model/trivia_dto.g.dart:174` | none | none | always_declare_return_types, inference_failure_on_function_return_type | Bazel only |
| S15 | lint in a committed generated BDD test (`test/feature/*_test.dart`, excluded) | generated | `feature/trivia/trivia_quiz/test/feature/trivia_quiz_timer_test.dart:256` | none | none | none | same (none) |
| S16 | lint in a Dart file no Bazel target lists | no target | `feature/trivia/trivia_quiz/tool/mc_seed_unlisted.dart:1` | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | none | stock only |
| S17 | lint in a standalone tool package (`tool/gen`, not a workspace member) | tool | `tool/gen/lib/src/since.dart:105` | inference_failure_on_function_return_type | inference_failure_on_function_return_type | none | stock only |
| S18 | lint in a Bazel-built tool package (`tool/mc_arch_check`) | tool | `tool/mc_arch_check/lib/src/arch_check.dart:448` | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | always_declare_return_types, inference_failure_on_function_return_type | same |
| S19 | lint in an excluded fixture (`**/test/fixtures/**`) | excluded | `utility/mc_analysis/test/fixtures/lints/unnecessary_overrides.dart:10` | none | none | none | same (none) |
| S20o | a package-level analysis_options.yaml enables `avoid_print` | options | `utility/mc_media/analysis_options.yaml:3` | none | none | none | same (none) |
| S20 | `print` under that package's own options file | library | `utility/mc_media/lib/src/image_resolver.dart:84` | avoid_print | avoid_print | none | stock only |

## Baseline (unseeded tree)

Stock: {'error': 91, 'warning': 15, 'info': 8}, exit 1. Bazel: {'error': 0, 'warning': 0, 'info': 0}, exit 0.

**Stock only** (114):

| Cause | Directory | Code | Count |
|---|---|---|---|
| a pubspec.yaml diagnostic: Bazel analyses .dart files and options files only | `app/mini_client` | asset_does_not_exist | 1 |
| a pubspec.yaml diagnostic: Bazel analyses .dart files and options files only | `app/sandbox` | asset_does_not_exist | 1 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_function | 64 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | uri_does_not_exist | 14 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | inference_failure_on_function_invocation | 10 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_identifier | 6 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_class | 4 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | always_put_control_body_on_new_line | 2 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_getter | 2 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | inference_failure_on_untyped_parameter | 2 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_method | 1 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | inference_failure_on_collection_literal | 1 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | unnecessary_null_checks | 1 |
| the file is in no Bazel target: Bazel checks a target's own files only | `utility/mc_fixtures_characters` | always_put_control_body_on_new_line | 1 |
| the file is in no Bazel target: Bazel checks a target's own files only | `utility/mc_fixtures_comics` | always_put_control_body_on_new_line | 1 |
| the file is in no Bazel target: Bazel checks a target's own files only | `utility/mc_fixtures_discovery` | always_put_control_body_on_new_line | 1 |
| the target is tagged `no-dart-analyze` (vendored code) | `third_party/flow_builder` | deprecated_member_use | 2 |

**Bazel only** (0):

none


## Seeded tree, outside the seeds

Stock: {'error': 93, 'warning': 23, 'info': 15}, exit 1. Bazel: {'error': 2, 'warning': 7, 'info': 6}, exit 1.

**Stock only** (114):

| Cause | Directory | Code | Count |
|---|---|---|---|
| a pubspec.yaml diagnostic: Bazel analyses .dart files and options files only | `app/mini_client` | asset_does_not_exist | 1 |
| a pubspec.yaml diagnostic: Bazel analyses .dart files and options files only | `app/sandbox` | asset_does_not_exist | 1 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_function | 64 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | uri_does_not_exist | 14 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | inference_failure_on_function_invocation | 10 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_identifier | 6 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_class | 4 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | always_put_control_body_on_new_line | 2 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_getter | 2 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | inference_failure_on_untyped_parameter | 2 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | undefined_method | 1 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | inference_failure_on_collection_literal | 1 |
| not in any package: stock analyses every Dart file under the root | `documents/evidence` | unnecessary_null_checks | 1 |
| the file is in no Bazel target: Bazel checks a target's own files only | `utility/mc_fixtures_characters` | always_put_control_body_on_new_line | 1 |
| the file is in no Bazel target: Bazel checks a target's own files only | `utility/mc_fixtures_comics` | always_put_control_body_on_new_line | 1 |
| the file is in no Bazel target: Bazel checks a target's own files only | `utility/mc_fixtures_discovery` | always_put_control_body_on_new_line | 1 |
| the target is tagged `no-dart-analyze` (vendored code) | `third_party/flow_builder` | deprecated_member_use | 2 |

**Bazel only** (0):

none

## Package-level analysis_options.yaml (the Bazel config lists only the root's)

| File | Includes mc_analysis | What it adds |
|---|---|---|
| `third_party/flow_builder/analysis_options.yaml` | no | `analyzer:`; `exclude:`; `- build/**` |
| `tool/gen/analysis_options.yaml` | no | `analyzer:`; `language:`; `strict-casts: true`; `strict-raw-types: true`; `strict-inference: true`; `formatter:`; `trailing_commas: preserve` |
| `tool/l10n_check/analysis_options.yaml` | yes | nothing |
| `tool/loc/analysis_options.yaml` | no | `formatter:`; `trailing_commas: preserve` |
| `tool/mc_arch_check/analysis_options.yaml` | yes | `analyzer:`; `exclude:`; `- "test/fixtures/**"` |
| `tool/mcgen/analysis_options.yaml` | no | `analyzer:`; `exclude:`; `- "bricks/**/__brick__/**"`; `- "test/golden/**"`; `language:`; `strict-casts: true`; `strict-raw-types: true`; `strict-inference: true`; `formatter:`; `trailing_commas: preserve` |
| `utility/mc_analysis/analysis_options.yaml` | yes | `analyzer:`; `exclude:`; `- "test/fixtures/**"` |
| `utility/mc_analysis/lib/analysis_options.yaml` | no | `analyzer:`; `exclude:`; `- "**/*.g.dart"`; `- "**/*.freezed.dart"`; `- "**/*.config.dart"`; `- "**/lib/src/l10n/*_l10n*.dart"`; `- "**/test/feature/*_test.dart"`; `language:`; `strict-casts: true`; `strict-raw-types: true`; `strict-inference: true`; `errors:`; `missing_required_param: error`; `missing_return: error`; `invalid_assignment: warning`; `invalid_annotation_target: ignore`; `linter:`; `rules:`; `- always_declare_return_types`; `- always_put_control_body_on_new_line`; `- always_use_package_imports`; `- annotate_overrides`; `- directives_ordering`; `- null_check_on_nullable_type_parameter`; `- package_names`; `- parameter_assignments`; `- unnecessary_brace_in_string_interps`; `- unnecessary_const`; `- unnecessary_constructor_name`; `- unnecessary_getters_setters`; `- unnecessary_library_directive`; `- unnecessary_new`; `- unnecessary_null_aware_assignments`; `- unnecessary_null_checks`; `- unnecessary_null_in_if_null_operators`; `- unnecessary_nullable_for_final_variable_declarations`; `- unnecessary_overrides`; `- unnecessary_parenthesis`; `- unawaited_futures` |
| `utility/mc_bloc_kit/analysis_options.yaml` | yes | nothing |
| `utility/mc_config/analysis_options.yaml` | yes | nothing |
| `utility/mc_di/analysis_options.yaml` | yes | nothing |
| `utility/mc_event_bus/analysis_options.yaml` | yes | nothing |
| `utility/mc_feature_flow/analysis_options.yaml` | yes | `analyzer:`; `exclude:`; `- build/**` |
| `utility/mc_formatters/analysis_options.yaml` | yes | nothing |
| `utility/mc_forms/analysis_options.yaml` | yes | nothing |
| `utility/mc_media/analysis_options.yaml` | yes | nothing |
| `utility/mc_monitoring/analysis_options.yaml` | yes | nothing |
| `utility/mc_paging/analysis_options.yaml` | yes | nothing |
| `utility/mc_prelude/analysis_options.yaml` | yes | nothing |
| `utility/mc_storage/analysis_options.yaml` | yes | nothing |

## Tracked Dart files in no Bazel target (266)

| Directory | Files | Example |
|---|---|---|
| `tool/mcgen/lib` | 137 | `tool/mcgen/lib/mcgen.dart` |
| `tool/mcgen/test` | 40 | `tool/mcgen/test/analyze_fw_test.dart` |
| `app/mini_client/integration_test` | 24 | `app/mini_client/integration_test/analytics_screens_test.dart` |
| `tool/gen/lib` | 9 | `tool/gen/lib/src/bdd/bdd_generator.dart` |
| `tool/gen/test` | 7 | `tool/gen/test/bdd_generator_test.dart` |
| `app/sandbox/universe_sandbox` | 4 | `app/sandbox/universe_sandbox/integration_test/characters_sandbox_link_after_flow_test.dart` |
| `documents/evidence/T-0031` | 4 | `documents/evidence/T-0031/verifier/cards_a11y_test.dart` |
| `documents/evidence/T-0050` | 4 | `documents/evidence/T-0050/verifier/verifier_favourite_probe_test.dart` |
| `tool/mcgen/bricks` | 4 | `tool/mcgen/bricks/feature_form_wizard_di/__brick__/lib/src/di/di_initializer.dart` |
| `documents/evidence/T-0029` | 3 | `documents/evidence/T-0029/engineer/generated/greeting_browse_test.dart` |
| `documents/evidence/T-0039` | 3 | `documents/evidence/T-0039/verifier/reverify-e055107/verifier_probe_test.dart` |
| `documents/evidence/T-0034` | 2 | `documents/evidence/T-0034/verifier/r2/verifier_probe_test.dart` |
| `documents/evidence/T-0086` | 2 | `documents/evidence/T-0086/verifier/scripts/levels_demo.dart` |
| `tool/loc/lib` | 2 | `tool/loc/lib/count.dart` |
| `app/mini_client/test_driver` | 1 | `app/mini_client/test_driver/integration_test.dart` |
| `documents/evidence/T-0018` | 1 | `documents/evidence/T-0018/verifier/verifier_blackbox_test.dart` |
| `documents/evidence/T-0035` | 1 | `documents/evidence/T-0035/verifier/verifier_probe_test.dart` |
| `documents/evidence/T-0036` | 1 | `documents/evidence/T-0036/verifier/verifier_back_test.dart` |
| `documents/evidence/T-0037` | 1 | `documents/evidence/T-0037/verifier/verifier_back_t0037_test.dart` |
| `documents/evidence/T-0040` | 1 | `documents/evidence/T-0040/verifier/verifier_back_t0040_test.dart` |
| `spike/bdd_sample/test` | 1 | `spike/bdd_sample/test/negative/step/i_see.dart` |
| `spike/di_sample/testdata` | 1 | `spike/di_sample/testdata/di_without_init.dart` |
| `tool/gen/bin` | 1 | `tool/gen/bin/gen.dart` |
| `tool/loc/bin` | 1 | `tool/loc/bin/loc.dart` |
| `tool/loc/test` | 1 | `tool/loc/test/loc_test.dart` |
| `tool/mcgen/bin` | 1 | `tool/mcgen/bin/mcgen.dart` |
| `utility/mc_fixtures_characters/tool` | 1 | `utility/mc_fixtures_characters/tool/update_snapshots.dart` |
| `utility/mc_fixtures_comics/tool` | 1 | `utility/mc_fixtures_comics/tool/update_snapshots.dart` |
| `utility/mc_fixtures_commerce/tool` | 1 | `utility/mc_fixtures_commerce/tool/update_snapshots.dart` |
| `utility/mc_fixtures_discovery/tool` | 1 | `utility/mc_fixtures_discovery/tool/update_snapshots.dart` |
| `utility/mc_fixtures_editorial/tool` | 1 | `utility/mc_fixtures_editorial/tool/update_snapshots.dart` |
| `utility/mc_fixtures_identity/tool` | 1 | `utility/mc_fixtures_identity/tool/update_snapshots.dart` |
| `utility/mc_fixtures_library/tool` | 1 | `utility/mc_fixtures_library/tool/update_snapshots.dart` |
| `utility/mc_fixtures_media/tool` | 1 | `utility/mc_fixtures_media/tool/generate_placeholders.dart` |
| `utility/mc_fixtures_platform/tool` | 1 | `utility/mc_fixtures_platform/tool/update_snapshots.dart` |

## The root excludes (`bazel-*`, `bazel-*/**`, `documents/**`), seeded tree

- Bazel: diagnostics identical (15 before, 15 after); `DartAnalyze` spawns executed: 717 of 717 targets analysed, `DartAnalyzerSummary` 0.
- Stock: {'error': 93, 'warning': 23, 'info': 15} before, {'error': 2, 'warning': 10, 'info': 12} after.

## Exit codes with one info-level lint (`utility/mc_formatters/lib/src/money.dart`)

| Command | Exit | Reported |
|---|---|---|
| `fvm flutter analyze --no-pub utility/mc_formatters` | 1 | unnecessary_parenthesis |
| `fvm flutter analyze --no-pub --no-fatal-infos utility/mc_formatters` | 0 | unnecessary_parenthesis |
| `fvm dart analyze utility/mc_formatters` | 0 | nothing |
| `fvm dart analyze --fatal-infos utility/mc_formatters` | 1 | nothing |
| `tool/bazelw build --config=lint //utility/mc_formatters/...` | 1 | unnecessary_parenthesis |

RESULT: PASS (table complete; 0 stock-only diagnostic(s) without a known cause, 0 Bazel-only)
