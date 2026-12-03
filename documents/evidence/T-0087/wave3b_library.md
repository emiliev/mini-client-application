# mcgen wave

HEAD `0eba9797`; the checkout

- modules (7): library_favourites library_reading_lists library_collections library_collection_stats library_history offline_downloads insights_reading_stats

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 7 module(s) (138 s)
- PASS: mcgen wire (2 s)
- PASS: mcgen buildgen (1 s)
- PASS: tool/gen.sh on 14 package(s), after wire (ADR-0019) (147 s)
- PASS: fvm dart pub get --offline (0 s)
- **FAIL**: bazel build --config=lint (mc_analysis, format) (6 s)
```
ERROR: /Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-a574b128702a99e78/feature/library/library_collection_stats/BUILD.bazel:70:16: Analyzing Dart sources of //feature/library/library_collection_stats:library_collection_stats against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_library rule target //feature/library/library_collection_stats:library_collection_stats) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
   info - feature/library/library_collection_stats/lib/src/domain/repository/library_collection_stats_repository.dart:6:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/favourites_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/library_collection_stats_section.dart:9:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/owned_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/shelves_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
ERROR: /Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-a574b128702a99e78/feature/insights/insights_reading_stats/BUILD.bazel:70:16: Analyzing Dart sources of //feature/insights/insights_reading_stats:insights_reading_stats against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_library rule target //feature/insights/insights_reading_stats:insights_reading_stats) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
   info - feature/insights/insights_reading_stats/lib/src/domain/repository/insights_reading_stats_repository.dart:6:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/collection_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/downloads_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/insights_reading_stats_section.dart:9:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/recent_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
...
   info - feature/insights/insights_reading_stats/lib/src/domain/repository/insights_reading_stats_repository.dart:6:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/collection_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/downloads_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/insights_reading_stats_section.dart:9:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/recent_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering

5 issues found.
[2,463 / 2,552] Summarizing Dart library //feature/library/library_reading_lists:library_reading_lists; 0s disk-cache, worker ... (14 actions, 9 running)
[2,494 / 2,552] Compiling Dart kernel module feature/insights/insights_reading_stats/insights_reading_stats.flutter.kmod; 1s disk-cache, worker ... (7 actions, 5 running)
[2,506 / 2,552] Compiling Dart kernel module feature/library/library_collections/library_collections.flutter.kmod; 0s disk-cache, worker ... (13 actions, 4 running)
[2,537 / 2,552] Compiling Dart kernel module feature/library/library_favourites/contract_test.flutter_entry.kmod; 0s disk-cache, worker ... (5 actions running)
INFO: Found 45 targets...
INFO: Elapsed time: 5.973s, Critical Path: 3.35s
INFO: 1680 processes: 872 action cache hit, 1486 internal, 86 darwin-sandbox, 108 worker.
ERROR: Build did NOT complete successfully
```
- **FAIL**: bazel test (uncached) (3 s)
```
ERROR: /Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-a574b128702a99e78/feature/library/library_collection_stats/BUILD.bazel:70:16: Analyzing Dart sources of //feature/library/library_collection_stats:library_collection_stats against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_library rule target //feature/library/library_collection_stats:library_collection_stats) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
   info - feature/library/library_collection_stats/lib/src/domain/repository/library_collection_stats_repository.dart:6:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/favourites_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/library_collection_stats_section.dart:9:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/owned_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/library/library_collection_stats/lib/src/presentation/widget/shelves_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
ERROR: /Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-a574b128702a99e78/feature/insights/insights_reading_stats/BUILD.bazel:70:16: Analyzing Dart sources of //feature/insights/insights_reading_stats:insights_reading_stats against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_library rule target //feature/insights/insights_reading_stats:insights_reading_stats) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
   info - feature/insights/insights_reading_stats/lib/src/domain/repository/insights_reading_stats_repository.dart:6:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/collection_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/downloads_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/insights_reading_stats_section.dart:9:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
   info - feature/insights/insights_reading_stats/lib/src/presentation/widget/recent_section.dart:4:1 - Sort directive sections alphabetically. Try sorting the directives. - directives_ordering
...
//feature/library/library_history:contract_test                          PASSED in 0.3s
//feature/library/library_history:flow_scope_test                        PASSED in 1.0s
//feature/library/library_reading_lists:architecture_test                PASSED in 0.2s
//feature/library/library_reading_lists:bdd_test                         PASSED in 2.2s
//feature/library/library_reading_lists:contract_test                    PASSED in 0.5s
//feature/library/library_reading_lists:flow_scope_test                  PASSED in 1.0s
//feature/offline/offline_downloads:architecture_test                    PASSED in 0.3s
//feature/offline/offline_downloads:bdd_test                             PASSED in 2.0s
//feature/offline/offline_downloads:contract_test                        PASSED in 0.3s
//feature/offline/offline_downloads:flow_scope_test                      PASSED in 1.1s

Executed 24 out of 24 tests: 24 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
All tests passed but there were other errors during the build.
```
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (8 s)
- **FAIL**: bazel test //app/... (the catalogue screen opens every wired flow) (22 s)
```
ERROR: /Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-a574b128702a99e78/app/wiring/library_wiring/BUILD.bazel:49:13: Analyzing Dart sources of //app/wiring/library_wiring:generated_routes_test against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_test rule target //app/wiring/library_wiring:generated_routes_test) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
...
//app/wiring/chronicle_wiring:generated_routes_test                      PASSED in 1.3s
//app/wiring/chronicle_wiring:routes_test                                PASSED in 1.5s
//app/wiring/commerce_wiring:routes_test                                 PASSED in 1.8s
//app/wiring/discovery_wiring:routes_test                                PASSED in 1.1s
//app/wiring/library_wiring:generated_routes_test                        PASSED in 1.1s
//app/wiring/library_wiring:routes_test                                  PASSED in 1.7s
//app/wiring/publishing_wiring:generated_routes_test                     PASSED in 1.5s
//app/wiring/publishing_wiring:routes_test                               PASSED in 1.5s
//app/wiring/universe_wiring:generated_routes_test                       PASSED in 1.3s
//app/wiring/universe_wiring:routes_test                                 PASSED in 2.0s

Executed 41 out of 41 tests: 41 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
All tests passed but there were other errors during the build.
```
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.5s
  - //app/mini_client:app_test                                               PASSED in 2.4s
  - //app/mini_client:bdd_test                                               PASSED in 1.7s
  - //app/mini_client:catalogue_test                                         PASSED in 7.5s
  - //app/mini_client:characters_search_route_test                           PASSED in 4.1s
  - //app/mini_client:comic_route_test                                       PASSED in 2.5s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 4.7s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.5s
  - //app/mini_client:not_found_test                                         PASSED in 3.4s
  - //app/mini_client:reading_list_route_test                                PASSED in 4.8s
  - //app/mini_client:search_route_test                                      PASSED in 4.0s
  - //app/mini_client:settings_route_test                                    PASSED in 4.5s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.1s
  - //app/mini_client:store_route_test                                       PASSED in 3.4s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.9s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 0.9s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 0.8s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 7.3s
  - //app/wiring/app_core:app_layer_test                                     PASSED in 0.6s
  - //app/wiring/app_core:appearance_shell_test                              PASSED in 1.0s
  - //app/wiring/app_core:boot_test                                          PASSED in 1.0s
  - //app/wiring/app_core:feature_flags_boot_test                            PASSED in 0.8s
  - //app/wiring/app_core:flow_results_hardening_test                        PASSED in 3.4s
  - //app/wiring/app_core:flow_results_test                                  PASSED in 1.3s
  - //app/wiring/app_core:formatters_root_test                               PASSED in 0.3s
  - //app/wiring/app_core:links_and_hooks_test                               PASSED in 0.5s
  - //app/wiring/app_core:route_nesting_test                                 PASSED in 0.6s
  - //app/wiring/app_core:router_observers_test                              PASSED in 1.0s
  - //app/wiring/app_core:router_ref_and_scheme_test                         PASSED in 0.7s
  - //app/wiring/app_core:sign_in_guard_router_test                          PASSED in 1.7s
  - //app/wiring/app_core:sign_in_guard_test                                 PASSED in 0.4s
  - //app/wiring/chronicle_wiring:generated_routes_test                      PASSED in 1.3s
  - //app/wiring/chronicle_wiring:routes_test                                PASSED in 1.5s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 1.8s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 1.1s
  - //app/wiring/library_wiring:generated_routes_test                        PASSED in 1.1s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.7s
  - //app/wiring/publishing_wiring:generated_routes_test                     PASSED in 1.5s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 1.5s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 1.3s
  - //app/wiring/universe_wiring:routes_test                                 PASSED in 2.0s
- PASS: mcgen gen --check (idempotent) (2 s)
- PASS: mcgen wire --check (2 s)
- PASS: mcgen buildgen --check (1 s)
- PASS: mcgen fixtures --check (1 s)
- PASS: tool/gen.sh --check on the wave's packages (151 s)
- PASS: tool/gen.sh --check --all (620 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (7 module(s)) | 6 |
| mcgen gen (with analysis) 7 module(s) | 138 |
| mcgen wire | 2 |
| mcgen buildgen | 1 |
| tool/gen.sh on 14 package(s), after wire (ADR-0019) | 147 |
| fvm dart pub get --offline | 0 |
| bazel build --config=lint (mc_analysis, format) (failed) | 6 |
| bazel test (uncached) (failed) | 3 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 8 |
| bazel test //app/... (the catalogue screen opens every wired flow) (failed) | 22 |
| mcgen gen --check (idempotent) | 2 |
| mcgen wire --check | 2 |
| mcgen buildgen --check | 1 |
| mcgen fixtures --check | 1 |
| tool/gen.sh --check on the wave's packages | 151 |
| tool/gen.sh --check --all | 620 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| library_favourites | list_detail | yes | yes | clean | 4 / 4 | 8 / 489 | 0 / 441 | - |
| library_reading_lists | list_detail | yes | yes | clean | 4 / 4 | 8 / 487 | 0 / 445 | - |
| library_collections | list_detail | yes | yes | clean | 4 / 4 | 8 / 487 | 0 / 439 | - |
| library_collection_stats | dashboard | yes | yes | **fail** | 2 / 2 | 492 / 591 | 223 / 215 | - |
| library_history | list_detail | yes | yes | clean | 4 / 4 | 8 / 479 | 0 / 436 | - |
| offline_downloads | list_detail | yes | yes | clean | 4 / 4 | 8 / 484 | 0 / 438 | - |
| insights_reading_stats | dashboard | yes | yes | **fail** | 2 / 2 | 492 / 592 | 219 / 213 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1464 | 1634 | +170 |
| files.other | 929 | 1017 | +88 |
| files.test | 1112 | 1208 | +96 |
| generated.bdd | 15332 | 16171 | +839 |
| generated.fixtures | 15340 | 15340 | +0 |
| generated.freezed | 47558 | 52313 | +4755 |
| generated.go_router | 1369 | 1526 | +157 |
| generated.injectable | 2705 | 3086 | +381 |
| generated.json | 1622 | 1738 | +116 |
| generated.l10n | 8645 | 9614 | +969 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 4372 | 4686 | +314 |
| packages | 107 | 114 | +7 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 47 | 54 | +7 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 32241 | 33646 | +1405 |
| source.scaffold | 26681 | 30290 | +3609 |
| test.hand | 63667 | 64451 | +784 |
| test.scaffold | 16736 | 19363 | +2627 |
| tooling | 50992 | 50992 | +0 |

## Test targets

```
//feature/insights/insights_reading_stats:architecture_test              PASSED in 0.2s
//feature/insights/insights_reading_stats:bdd_test                       PASSED in 1.4s
//feature/library/library_collection_stats:architecture_test             PASSED in 0.2s
//feature/library/library_collection_stats:bdd_test                      PASSED in 1.4s
//feature/library/library_collections:architecture_test                  PASSED in 0.3s
//feature/library/library_collections:bdd_test                           PASSED in 2.1s
//feature/library/library_collections:contract_test                      PASSED in 0.5s
//feature/library/library_collections:flow_scope_test                    PASSED in 1.0s
//feature/library/library_favourites:architecture_test                   PASSED in 0.3s
//feature/library/library_favourites:bdd_test                            PASSED in 2.0s
//feature/library/library_favourites:contract_test                       PASSED in 0.5s
//feature/library/library_favourites:flow_scope_test                     PASSED in 1.0s
//feature/library/library_history:architecture_test                      PASSED in 0.3s
//feature/library/library_history:bdd_test                               PASSED in 2.1s
//feature/library/library_history:contract_test                          PASSED in 0.3s
//feature/library/library_history:flow_scope_test                        PASSED in 1.0s
//feature/library/library_reading_lists:architecture_test                PASSED in 0.2s
//feature/library/library_reading_lists:bdd_test                         PASSED in 2.2s
//feature/library/library_reading_lists:contract_test                    PASSED in 0.5s
//feature/library/library_reading_lists:flow_scope_test                  PASSED in 1.0s
//feature/offline/offline_downloads:architecture_test                    PASSED in 0.3s
//feature/offline/offline_downloads:bdd_test                             PASSED in 2.0s
//feature/offline/offline_downloads:contract_test                        PASSED in 0.3s
//feature/offline/offline_downloads:flow_scope_test                      PASSED in 1.1s
Executed 24 out of 24 tests: 24 tests pass.
```

**FAIL: wave**
