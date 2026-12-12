# T-0097-engineer-counts3

Timings: not reported (counts-only / shared machine)

| Cell | Exit | Spawns | DartAnalyze | Summary | Format | Kernel | Link | Peak GiB | Issues |
|---|---|---|---|---|---|---|---|---|---|
| B4-A-C | 0 | 2318 | 717 | 300 | 545 | 5 | - | 5.30 | - |

## Analysis targets that re-ran, per edit


## Critical path and parallelism of the clean builds

- **B4-A-C**: critical path 48.5 s (action 'Analyzing Dart sources of //app/mini_client:characters_search_route_test against summaries' 31.8 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 7.2 s; action 'Compiling Dart aot-snapshot @@ai_rules_dart+//dart/private/tools:analyzer_summary [for tool]' 6.2 s; action 'Compiling Dart kernel @@ai_rules_dart+//dart/private/tools:compile_wrapper [for tool]' 1.6 s); processes alive at once, by class: analyzer 10, bazel-server 3, dart_other 21, format_worker 4, gen_snapshot 2, other 2, tool_build 6, wrapper 2

## Peak footprint by class (GiB)

- **B4-A-C**: bazel-server 1.71, analyzer 0.96, format_worker 0.41, gen_snapshot 0.20, tool_build 0.16, dart_other 0.05

## Resident after the build (idle server tree)

