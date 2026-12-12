# T-0097-engineer-counts2

Timings: not reported (counts-only / shared machine)

| Cell | Exit | Spawns | DartAnalyze | Summary | Format | Kernel | Link | Peak GiB | Issues |
|---|---|---|---|---|---|---|---|---|---|
| B4-D-warmclean | 0 | 4696 | 717 | 348 | 545 | 906 | 508 | 7.82 | - |
| B4-D-N | 0 | 0 | - | - | - | - | - | 6.02 | - |
| B4-D-N r1 | 0 | 0 | - | - | - | - | - | 6.01 | - |
| B4-D-NR | 0 | 0 | - | - | - | - | - | 1.65 | - |
| B4-D-E01 | 0 | 43 | 19 | 1 | - | 1 | 21 | 4.69 | - |
| B4-D-E02 | 0 | 56 | 24 | 2 | - | 7 | 21 | 5.36 | - |
| B4-D-E03 | 0 | 569 | 251 | 2 | 1 | 2 | 311 | 5.03 | - |
| B4-D-E04 | 0 | 1035 | 465 | 95 | 1 | 159 | 311 | 6.55 | - |
| B4-D-E07 | 0 | 55 | 24 | 2 | - | 6 | 21 | 6.45 | - |
| B4-D-E13 | 0 | 4 | 1 | - | - | 1 | 1 | 4.66 | - |
| B4-D-E30 | 0 | 5 | 1 | - | 1 | 1 | 1 | 4.68 | - |
| B4-D-E31 | 1 | 40 | 16 | 1 | - | 1 | 21 | 5.90 | - |
| B4-D-restored | 0 | 0 | - | - | - | - | - | 5.56 | - |
| B4-W-C | 0 | 4696 | 717 | 348 | 545 | 906 | 508 | 14.09 | - |
| SD-clean | 3 | - | - | - | - | - | - | 2.02 | 91/15/8 |
| SD-warm-warmup | 3 | - | - | - | - | - | - | 1.98 | 91/15/8 |
| SD-warm | 3 | - | - | - | - | - | - | 1.68 | 91/15/8 |
| SF-warm-warmup | 1 | - | - | - | - | - | - | 1.75 | 91/15/8 |
| SF-warm | 1 | - | - | - | - | - | - | 1.58 | 91/15/8 |
| stock-links-build | 0 | 4696 | 717 | 348 | 545 | 906 | 508 | 7.92 | - |
| SF-warm-links-warmup | 1 | - | - | - | - | - | - | 9.00 | 207137/49677/56150 |
| SF-warm-links | 1 | - | - | - | - | - | - | 10.05 | 207137/49677/56150 |
| SF-warm-links-excluded-warmup | 1 | - | - | - | - | - | - | 1.78 | 91/15/8 |
| SF-warm-links-excluded | 1 | - | - | - | - | - | - | 1.65 | 91/15/8 |
| SD-series-warmup | 3 | - | - | - | - | - | - | 1.98 | 91/15/8 |
| SD-N | 3 | - | - | - | - | - | - | 1.71 | 91/15/8 |
| SD-N r1 | 3 | - | - | - | - | - | - | 1.55 | 91/15/8 |
| SD-E01 | 3 | - | - | - | - | - | - | 1.28 | 91/15/8 |
| SD-E02 | 3 | - | - | - | - | - | - | 1.16 | 91/15/8 |
| SD-E03 | 3 | - | - | - | - | - | - | 0.94 | 91/15/8 |
| SD-E04 | 3 | - | - | - | - | - | - | 0.57 | 91/15/8 |
| SD-E30 | 3 | - | - | - | - | - | - | 0.54 | 91/15/8 |
| SD-E31 | 3 | - | - | - | - | - | - | 0.53 | 91/15/9 |

## Analysis targets that re-ran, per edit

- **B4-D-E01**: 19: `//app/mini_client:analytics_screens_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test`, `//app/mini_client:settings_route_test`, `//app/mini_client:sign_in_guard_app_test`, `//app/mini_client:store_route_test` …
- **B4-D-E02**: 24: `//app/mini_client:analytics_screens_test`, `//app/mini_client:app_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:links_after_flow_test`, `//app/mini_client:mini_client_lib`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test` …
- **B4-D-E03**: 251: `//app/mini_client:analytics_screens_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test`, `//app/mini_client:settings_route_test`, `//app/mini_client:sign_in_guard_app_test`, `//app/mini_client:store_route_test` …
- **B4-D-E07**: 24: `//app/mini_client:analytics_screens_test`, `//app/mini_client:app_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:links_after_flow_test`, `//app/mini_client:mini_client_lib`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test` …
- **B4-D-E13**: 1: `//feature/trivia/trivia_quiz:bdd_test`
- **B4-D-E30**: 1: `//feature/trivia/trivia_quiz:engine_test`
- **B4-D-E31**: 16: `//app/mini_client:analytics_screens_test`, `//app/mini_client:bdd_test`, `//app/mini_client:catalogue_test`, `//app/mini_client:characters_search_route_test`, `//app/mini_client:comic_route_test`, `//app/mini_client:deep_link_back_stack_test`, `//app/mini_client:not_found_test`, `//app/mini_client:reading_list_route_test`, `//app/mini_client:search_route_test`, `//app/mini_client:settings_route_test`, `//app/mini_client:sign_in_guard_app_test`, `//app/mini_client:store_route_test` …

## Critical path and parallelism of the clean builds

- **B4-D-warmclean**: critical path 125.0 s (action 'Analyzing Dart sources of //app/mini_client:comic_route_test against summaries' 72.6 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 25.5 s; action 'Compiling Dart aot-snapshot @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 18.5 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:compile_wrapper [for tool]' 3.5 s); processes alive at once, by class: analyzer 9, assets_tool 4, bazel-server 3, dart_other 16, format_worker 5, gen_snapshot 4, kernel_link 3, module_compiler 8, native 1, other 6, tool_build 11, wrapper 8
- **B4-W-C**: critical path 97.2 s (action 'Analyzing Dart sources of //app/mini_client:store_route_test against summaries' 66.8 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 15.3 s; action 'Compiling Dart aot-snapshot @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 10.3 s; action 'Summarizing Dart embedder SDK @@ai_rules_flutter++flutter+flutter_sky_engine//sky_engine:sky_engine' 2.0 s); processes alive at once, by class: analyzer 21, assets_tool 4, bazel-server 4, dart_other 16, format_worker 5, gen_snapshot 4, kernel_link 3, module_compiler 7, native 1, other 4, tool_build 11, wrapper 8

## Peak footprint by class (GiB)

- **B4-D-warmclean**: bazel-server 1.61, module_compiler 1.01, analyzer 0.95, format_worker 0.41, tool_build 0.31, gen_snapshot 0.25
- **B4-W-C**: bazel-server 2.13, module_compiler 1.03, analyzer 0.90, format_worker 0.40, tool_build 0.31, gen_snapshot 0.23
- **SD-clean**: stock_analyzer 1.99, stock_driver 0.03
- **SD-warm-warmup**: stock_analyzer 1.95, stock_driver 0.03
- **SD-warm**: stock_analyzer 1.64, stock_driver 0.03
- **SF-warm-warmup**: stock_analyzer 1.64, stock_driver 0.10
- **SF-warm**: stock_analyzer 1.47, stock_driver 0.10
- **SF-warm-links-warmup**: stock_analyzer 8.76, stock_driver 0.94, other 0.00
- **SF-warm-links**: stock_analyzer 9.80, stock_driver 0.94
- **SF-warm-links-excluded-warmup**: stock_analyzer 1.68, stock_driver 0.10
- **SF-warm-links-excluded**: stock_analyzer 1.54, stock_driver 0.10
- **SD-series-warmup**: stock_analyzer 1.95, stock_driver 0.03
- **SD-N**: stock_analyzer 1.67, stock_driver 0.03
- **SD-N**: stock_analyzer 1.52, stock_driver 0.03
- **SD-E01**: stock_analyzer 1.24, stock_driver 0.03
- **SD-E02**: stock_analyzer 1.12, stock_driver 0.03
- **SD-E03**: stock_analyzer 0.91, stock_driver 0.03
- **SD-E04**: stock_analyzer 0.53, stock_driver 0.03
- **SD-E30**: stock_analyzer 0.50, stock_driver 0.03
- **SD-E31**: stock_analyzer 0.49, stock_driver 0.03

## Resident after the build (idle server tree)

- **B4-D-resident-after-clean**: 5.99 GiB in 23 processes: module_compiler 8 x (max 0.69, sum 2.74), analyzer 8 x (max 0.22, sum 1.42), bazel-server 1 x (max 1.14, sum 1.14), format_worker 4 x (max 0.13, sum 0.53), kernel_link 2 x (max 0.13, sum 0.16)
- **B4-D-resident-after-edits**: 2.70 GiB in 11 processes: bazel-server 1 x (max 1.15, sum 1.15), module_compiler 3 x (max 0.32, sum 0.72), analyzer 3 x (max 0.35, sum 0.56), kernel_link 3 x (max 0.06, sum 0.15), format_worker 1 x (max 0.12, sum 0.12)
