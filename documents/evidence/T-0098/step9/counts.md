# T-0098-engineer-counts

Timings: not reported (counts-only / shared machine)

| Cell | Exit | Spawns | DartAnalyze | Summary | Format | Kernel | Link | Peak GiB | Issues |
|---|---|---|---|---|---|---|---|---|---|
| B4-D-warmclean | 0 | 4317 | 721 | 363 | 549 | 910 | 511 | 5.39 | - |
| B4-D-N | 0 | 0 | - | - | - | - | - | 5.57 | - |
| B4-D-NR | 0 | 0 | - | - | - | - | - | 1.46 | - |
| B4-D-E01 | 0 | 25 | 1 | 1 | - | 1 | 21 | 2.38 | - |
| B4-D-E02 | 0 | 56 | 25 | 2 | - | 7 | 21 | 2.58 | - |
| B4-D-E03 | 0 | 320 | 1 | 2 | 1 | 2 | 313 | 2.69 | - |
| B4-D-E04 | 0 | 1040 | 469 | 95 | 1 | 161 | 313 | 3.97 | - |
| B4-D-restored | 0 | 0 | - | - | - | - | - | 4.03 | - |

## Analysis targets that re-ran, per edit

- **B4-D-E01**: 1: `//feature/trivia/trivia_quiz:trivia_quiz`
- **B4-D-E02**: 25: `//app/mini_client:analytics_screens_test`, `//app/mini_client:app_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:e2e_sources`, `//app/mini_client:links_after_flow_test`, `//app/mini_client:mini_client_lib`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test` …
- **B4-D-E03**: 1: `//utility/mc_prelude:mc_prelude`

## Critical path and parallelism of the clean builds

- **B4-D-warmclean**: critical path 30.5 s (action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 8.7 s; action 'Compiling Dart aot-snapshot @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 7.7 s; action 'Summarizing Dart library @@ai_rules_flutter++flutter+pub_deps__flutter//:flutter' 5.8 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:compile_wrapper [for tool]' 1.8 s); processes alive at once, by class: analyzer 7, assets_tool 4, bazel-server 2, dart_other 20, format_worker 3, gen_snapshot 4, kernel_link 3, module_compiler 8, native 1, other 5, tool_build 11, wrapper 7

## DartAnalyze in source mode (the whole closure staged, no summaries)

- **B4-D-warmclean**: 0 of 721 actions; 0 % of 47.0 s of action time

## Peak footprint by class (GiB)

- **B4-D-warmclean**: bazel-server 1.59, module_compiler 0.73, analyzer 0.60, format_worker 0.40, tool_build 0.31, gen_snapshot 0.29

## Resident after the build (idle server tree)

- **B4-D-resident-after-clean**: 5.38 GiB in 13 processes: module_compiler 8 x (max 0.70, sum 3.09), bazel-server 1 x (max 1.60, sum 1.60), analyzer 2 x (max 0.32, sum 0.55), kernel_link 1 x (max 0.14, sum 0.14), format_worker 1 x (max 0.01, sum 0.01)
- **B4-D-resident-after-edits**: 3.92 GiB in 13 processes: module_compiler 8 x (max 0.36, sum 1.92), bazel-server 1 x (max 1.49, sum 1.49), analyzer 2 x (max 0.22, sum 0.42), kernel_link 1 x (max 0.08, sum 0.08), format_worker 1 x (max 0.01, sum 0.01)
