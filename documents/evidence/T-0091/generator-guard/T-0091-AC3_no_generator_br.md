# T-0091-AC3: no code generator in the Bazel build (ADR-0019)

## l10n.yaml files

- l10n.yaml files: 0

## Generator targets in //...

- generator targets: 1 (kinds checked: flutter_gen_l10n, dart_build_runner_rule, build_runner_entry, build_runner_tool, build_runner_facts, build_runner_sdk_summary, build_runner_unavailable)
  - GENERATOR_TARGET //spike/t0091_gen_probe:gen  (dart_build_runner_rule: a code generator in the build, ADR-0019)

## Generator actions in the app's graph

- generator actions: 0 (mnemonics checked: FlutterGenL10n, DartBuildRunner, DartBuildRunnerEntry, DartBuildRunnerFacts, DartBuildRunnerSdkSummary)


**FAIL T-0091-AC3_no_generator_in_build**
