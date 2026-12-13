# T-0097-engineer-counts4

Timings: not reported (counts-only / shared machine)

| Cell | Exit | Spawns | DartAnalyze | Summary | Format | Kernel | Link | Peak GiB | Issues |
|---|---|---|---|---|---|---|---|---|---|
| B4-D-warmclean | 0 | 4712 | 719 | 353 | 547 | 908 | 509 | 8.59 | - |
| B4-D-N | 0 | 0 | - | - | - | - | - | 5.85 | - |
| B4-D-E01 | 0 | 43 | 19 | 1 | - | 1 | 21 | 8.34 | - |
| B4-D-E02 | 0 | 57 | 25 | 2 | - | 7 | 21 | 8.25 | - |
| B4-D-E03 | 0 | 569 | 251 | 2 | 1 | 2 | 311 | 8.82 | - |
| B4-D-E04 | 0 | 1038 | 467 | 96 | 1 | 159 | 311 | 9.53 | - |
| B4-D-restored | 0 | 0 | - | - | - | - | - | 8.80 | - |

## Analysis targets that re-ran, per edit

- **B4-D-E01**: 19: `//app/mini_client:analytics_screens_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test`, `//app/mini_client:settings_route_test`, `//app/mini_client:sign_in_guard_app_test`, `//app/mini_client:store_route_test` …
- **B4-D-E02**: 25: `//app/mini_client:analytics_screens_test`, `//app/mini_client:app_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:e2e_sources`, `//app/mini_client:links_after_flow_test`, `//app/mini_client:mini_client_lib`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test` …
- **B4-D-E03**: 251: `//app/mini_client:analytics_screens_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test`, `//app/mini_client:settings_route_test`, `//app/mini_client:sign_in_guard_app_test`, `//app/mini_client:store_route_test` …

## Critical path and parallelism of the clean builds

- **B4-D-warmclean**: critical path 66.1 s (action 'Analyzing Dart sources of //app/mini_client:search_route_test against summaries' 36.1 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 13.3 s; action 'Compiling Dart aot-snapshot @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 11.2 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:compile_wrapper [for tool]' 2.5 s); processes alive at once, by class: analyzer 8, assets_tool 4, bazel-server 2, dart_other 14, format_worker 5, gen_snapshot 3, kernel_link 3, module_compiler 8, other 4, tool_build 11, wrapper 9

## DartAnalyze in source mode (the whole closure staged, no summaries)

- **B4-D-warmclean**: 268 of 719 actions; 96 % of 2174.1 s of action time

## Peak footprint by class (GiB)

- **B4-D-warmclean**: bazel-server 2.36, module_compiler 1.03, analyzer 0.98, format_worker 0.40, tool_build 0.33, gen_snapshot 0.20

## Resident after the build (idle server tree)

- **B4-D-resident-after-clean**: 5.82 GiB in 24 processes: module_compiler 8 x (max 0.79, sum 2.56), analyzer 8 x (max 0.23, sum 1.38), bazel-server 1 x (max 1.18, sum 1.18), format_worker 4 x (max 0.14, sum 0.54), kernel_link 3 x (max 0.10, sum 0.17)
- **B4-D-resident-after-edits**: 8.56 GiB in 25 processes: analyzer 8 x (max 0.75, sum 3.16), module_compiler 8 x (max 0.77, sum 2.97), bazel-server 1 x (max 1.59, sum 1.59), format_worker 4 x (max 0.14, sum 0.53), kernel_link 4 x (max 0.12, sum 0.31)
