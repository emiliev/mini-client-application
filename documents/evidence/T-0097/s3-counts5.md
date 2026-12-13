# T-0097-engineer-counts5

Timings: not reported (counts-only / shared machine)

| Cell | Exit | Spawns | DartAnalyze | Summary | Format | Kernel | Link | Peak GiB | Issues |
|---|---|---|---|---|---|---|---|---|---|
| B4-D-warmclean | 0 | 4739 | 721 | 368 | 549 | 910 | 511 | 8.18 | - |
| B4-D-N | 0 | 0 | - | - | - | - | - | 7.22 | - |
| B4-D-E01 | 0 | 25 | 1 | 1 | - | 1 | 21 | 7.55 | - |
| B4-D-E02 | 0 | 57 | 25 | 2 | - | 7 | 21 | 7.64 | - |
| B4-D-E03 | 0 | 332 | 12 | 2 | 1 | 2 | 313 | 9.04 | - |
| B4-D-E04 | 0 | 1043 | 469 | 95 | 1 | 161 | 313 | 9.09 | - |
| B4-D-restored | 0 | 0 | - | - | - | - | - | 8.32 | - |

## Analysis targets that re-ran, per edit

- **B4-D-E01**: 1: `//feature/trivia/trivia_quiz:trivia_quiz`
- **B4-D-E02**: 25: `//app/mini_client:analytics_screens_test`, `//app/mini_client:app_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:e2e_sources`, `//app/mini_client:links_after_flow_test`, `//app/mini_client:mini_client_lib`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test` …
- **B4-D-E03**: 12: `//utility/mc_prelude:mc_prelude`, `//utility/mc_test_steps:mc_test_steps`, `//utility/mc_test_steps:the_analytics_event_was_tracked_with`, `//utility/mc_test_steps:the_app_finishes_writing_to_storage`, `//utility/mc_test_steps:the_app_finishes_writing_to_storage_never_showing`, `//utility/mc_test_steps:the_backend_fails_with`, `//utility/mc_test_steps:the_backend_fails_with_once`, `//utility/mc_test_steps:the_backend_received_with_the_body`, `//utility/mc_test_utils:init_flow`, `//utility/mc_test_utils:mc_test_utils`, `//utility/mc_test_utils:session`, `//utility/mc_test_utils:test_container`

## Critical path and parallelism of the clean builds

- **B4-D-warmclean**: critical path 34.4 s (action 'Analyzing Dart sources of //utility/mc_test_utils:init_flow against summaries' 13.9 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 8.7 s; action 'Compiling Dart aot-snapshot @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 7.8 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:compile_wrapper [for tool]' 2.0 s); processes alive at once, by class: analyzer 8, assets_tool 4, bazel-server 3, dart_other 15, format_worker 4, frontend_server 1, gen_snapshot 3, kernel_link 3, module_compiler 8, other 4, tool_build 11, wrapper 7

## DartAnalyze in source mode (the whole closure staged, no summaries)

- **B4-D-warmclean**: 13 of 721 actions; 45 % of 221.7 s of action time

## Peak footprint by class (GiB)

- **B4-D-warmclean**: bazel-server 1.78, module_compiler 1.00, analyzer 0.62, format_worker 0.40, tool_build 0.33, gen_snapshot 0.20

## Resident after the build (idle server tree)

- **B4-D-resident-after-clean**: 7.20 GiB in 24 processes: module_compiler 8 x (max 0.96, sum 3.44), bazel-server 1 x (max 1.78, sum 1.78), analyzer 8 x (max 0.19, sum 1.19), format_worker 4 x (max 0.14, sum 0.53), kernel_link 3 x (max 0.10, sum 0.25)
- **B4-D-resident-after-edits**: 7.46 GiB in 25 processes: module_compiler 8 x (max 0.80, sum 3.47), bazel-server 1 x (max 1.84, sum 1.84), analyzer 8 x (max 0.20, sum 1.27), format_worker 4 x (max 0.14, sum 0.53), kernel_link 4 x (max 0.12, sum 0.36)
