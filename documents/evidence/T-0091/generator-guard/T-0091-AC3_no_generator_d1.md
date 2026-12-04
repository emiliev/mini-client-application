# T-0091-AC3: no code generator in the Bazel build (ADR-0019)

## l10n.yaml files

- l10n.yaml files: 1
  - L10N_YAML feature/creators/creators_search/l10n.yaml  (rules_flutter would run gen-l10n in Bazel and drop the committed output, ADR-0019; put the options in l10n.gen.yaml)

## Generator targets in //...

- generator targets: 1 (kinds checked: flutter_gen_l10n, dart_build_runner_rule, build_runner_entry, build_runner_tool, build_runner_facts, build_runner_sdk_summary, build_runner_unavailable)
  - GENERATOR_TARGET //feature/creators/creators_search:_gen_l10n  (flutter_gen_l10n: a code generator in the build, ADR-0019)

## Generator actions in the app's graph

- generator actions: 2 (mnemonics checked: FlutterGenL10n, DartBuildRunner, DartBuildRunnerEntry, DartBuildRunnerFacts, DartBuildRunnerSdkSummary)
  - GENERATOR_ACTION FlutterGenL10n: 2  (a code generator action in the app's graph, ADR-0019)


**FAIL T-0091-AC3_no_generator_in_build**
