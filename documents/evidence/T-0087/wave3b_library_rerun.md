# mcgen wave

HEAD `914edb0d`; the checkout

- modules (7): library_favourites library_reading_lists library_collections library_collection_stats library_history offline_downloads insights_reading_stats

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 7 module(s) (80 s)
- PASS: mcgen wire (2 s)
- PASS: mcgen buildgen (1 s)
- PASS: tool/gen.sh on 14 package(s), after wire (ADR-0019) (65 s)
- PASS: fvm dart pub get --offline (1 s)
- PASS: bazel build --config=lint (mc_analysis, format) (6 s)
- PASS: bazel test (uncached) (4 s)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (4 s)
- **FAIL**: bazel test //app/... (the catalogue screen opens every wired flow) (12 s)
```
ERROR: /Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-a574b128702a99e78/app/wiring/library_wiring/BUILD.bazel:49:13: Analyzing Dart sources of //app/wiring/library_wiring:generated_routes_test against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_test rule target //app/wiring/library_wiring:generated_routes_test) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
...
//app/mini_client:links_after_flow_test                                  PASSED in 1.3s
//app/mini_client:not_found_test                                         PASSED in 3.8s
//app/mini_client:reading_list_route_test                                PASSED in 4.6s
//app/mini_client:search_route_test                                      PASSED in 3.7s
//app/mini_client:settings_route_test                                    PASSED in 4.3s
//app/mini_client:sign_in_guard_app_test                                 PASSED in 6.8s
//app/mini_client:store_route_test                                       PASSED in 3.1s
//app/mini_client:trivia_route_test                                      PASSED in 3.6s
//app/wiring/library_wiring:generated_routes_test                        PASSED in 0.9s
//app/wiring/library_wiring:routes_test                                  PASSED in 1.3s

Executed 17 out of 41 tests: 41 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
All tests passed but there were other errors during the build.
```
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test      (cached) PASSED in 0.9s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test     (cached) PASSED in 0.8s
  - //app/wiring/account_wiring:routes_test                         (cached) PASSED in 7.3s
  - //app/wiring/app_core:app_layer_test                            (cached) PASSED in 0.6s
  - //app/wiring/app_core:appearance_shell_test                     (cached) PASSED in 1.0s
  - //app/wiring/app_core:boot_test                                 (cached) PASSED in 1.0s
  - //app/wiring/app_core:feature_flags_boot_test                   (cached) PASSED in 0.8s
  - //app/wiring/app_core:flow_results_hardening_test               (cached) PASSED in 3.4s
  - //app/wiring/app_core:flow_results_test                         (cached) PASSED in 1.3s
  - //app/wiring/app_core:formatters_root_test                      (cached) PASSED in 0.3s
  - //app/wiring/app_core:links_and_hooks_test                      (cached) PASSED in 0.5s
  - //app/wiring/app_core:route_nesting_test                        (cached) PASSED in 0.6s
  - //app/wiring/app_core:router_observers_test                     (cached) PASSED in 1.0s
  - //app/wiring/app_core:router_ref_and_scheme_test                (cached) PASSED in 0.7s
  - //app/wiring/app_core:sign_in_guard_router_test                 (cached) PASSED in 1.7s
  - //app/wiring/app_core:sign_in_guard_test                        (cached) PASSED in 0.4s
  - //app/wiring/chronicle_wiring:generated_routes_test             (cached) PASSED in 1.3s
  - //app/wiring/chronicle_wiring:routes_test                       (cached) PASSED in 1.5s
  - //app/wiring/commerce_wiring:routes_test                        (cached) PASSED in 1.8s
  - //app/wiring/discovery_wiring:routes_test                       (cached) PASSED in 1.1s
  - //app/wiring/publishing_wiring:generated_routes_test            (cached) PASSED in 1.5s
  - //app/wiring/publishing_wiring:routes_test                      (cached) PASSED in 1.5s
  - //app/wiring/universe_wiring:generated_routes_test              (cached) PASSED in 1.3s
  - //app/wiring/universe_wiring:routes_test                        (cached) PASSED in 2.0s
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.1s
  - //app/mini_client:app_test                                               PASSED in 2.0s
  - //app/mini_client:bdd_test                                               PASSED in 1.5s
  - //app/mini_client:catalogue_test                                         PASSED in 9.0s
  - //app/mini_client:characters_search_route_test                           PASSED in 3.9s
  - //app/mini_client:comic_route_test                                       PASSED in 2.3s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 5.0s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.3s
  - //app/mini_client:not_found_test                                         PASSED in 3.8s
  - //app/mini_client:reading_list_route_test                                PASSED in 4.6s
  - //app/mini_client:search_route_test                                      PASSED in 3.7s
  - //app/mini_client:settings_route_test                                    PASSED in 4.3s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.8s
  - //app/mini_client:store_route_test                                       PASSED in 3.1s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.6s
  - //app/wiring/library_wiring:generated_routes_test                        PASSED in 0.9s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.3s
- PASS: mcgen gen --check (idempotent) (2 s)
- PASS: mcgen wire --check (2 s)
- PASS: mcgen buildgen --check (1 s)
- PASS: mcgen fixtures --check (1 s)
- PASS: tool/gen.sh --check on the wave's packages (155 s)
- PASS: tool/gen.sh --check --all (624 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (7 module(s)) | 6 |
| mcgen gen (with analysis) 7 module(s) | 80 |
| mcgen wire | 2 |
| mcgen buildgen | 1 |
| tool/gen.sh on 14 package(s), after wire (ADR-0019) | 65 |
| fvm dart pub get --offline | 1 |
| bazel build --config=lint (mc_analysis, format) | 6 |
| bazel test (uncached) | 4 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 4 |
| bazel test //app/... (the catalogue screen opens every wired flow) (failed) | 12 |
| mcgen gen --check (idempotent) | 2 |
| mcgen wire --check | 2 |
| mcgen buildgen --check | 1 |
| mcgen fixtures --check | 1 |
| tool/gen.sh --check on the wave's packages | 155 |
| tool/gen.sh --check --all | 624 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| library_favourites | list_detail | kept | yes | clean | 4 / 4 | 8 / 489 | 0 / 441 | - |
| library_reading_lists | list_detail | kept | yes | clean | 4 / 4 | 8 / 487 | 0 / 445 | - |
| library_collections | list_detail | kept | yes | clean | 4 / 4 | 8 / 487 | 0 / 439 | - |
| library_collection_stats | dashboard | yes | yes | clean | 2 / 2 | 492 / 591 | 223 / 215 | - |
| library_history | list_detail | kept | yes | clean | 4 / 4 | 8 / 479 | 0 / 436 | - |
| offline_downloads | list_detail | kept | yes | clean | 4 / 4 | 8 / 484 | 0 / 438 | - |
| insights_reading_stats | dashboard | yes | yes | clean | 2 / 2 | 492 / 592 | 219 / 213 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1578 | 1634 | +56 |
| files.other | 995 | 1017 | +22 |
| files.test | 1178 | 1208 | +30 |
| generated.bdd | 15952 | 16171 | +219 |
| generated.fixtures | 15340 | 15340 | +0 |
| generated.freezed | 51331 | 52313 | +982 |
| generated.go_router | 1526 | 1526 | +0 |
| generated.injectable | 2986 | 3086 | +100 |
| generated.json | 1738 | 1738 | +0 |
| generated.l10n | 9308 | 9614 | +306 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 4686 | 4686 | +0 |
| packages | 112 | 114 | +2 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 52 | 54 | +2 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 32662 | 33646 | +984 |
| source.scaffold | 29107 | 30290 | +1183 |
| test.hand | 64009 | 64451 | +442 |
| test.scaffold | 18935 | 19363 | +428 |
| tooling | 51007 | 51007 | +0 |

## Test targets

```
//feature/insights/insights_reading_stats:architecture_test              PASSED in 0.2s
//feature/insights/insights_reading_stats:bdd_test                       PASSED in 1.6s
//feature/library/library_collection_stats:architecture_test             PASSED in 0.2s
//feature/library/library_collection_stats:bdd_test                      PASSED in 1.4s
//feature/library/library_collections:architecture_test                  PASSED in 0.2s
//feature/library/library_collections:bdd_test                           PASSED in 1.9s
//feature/library/library_collections:contract_test                      PASSED in 0.5s
//feature/library/library_collections:flow_scope_test                    PASSED in 1.0s
//feature/library/library_favourites:architecture_test                   PASSED in 0.2s
//feature/library/library_favourites:bdd_test                            PASSED in 1.9s
//feature/library/library_favourites:contract_test                       PASSED in 0.5s
//feature/library/library_favourites:flow_scope_test                     PASSED in 1.0s
//feature/library/library_history:architecture_test                      PASSED in 0.2s
//feature/library/library_history:bdd_test                               PASSED in 2.1s
//feature/library/library_history:contract_test                          PASSED in 0.5s
//feature/library/library_history:flow_scope_test                        PASSED in 1.1s
//feature/library/library_reading_lists:architecture_test                PASSED in 0.2s
//feature/library/library_reading_lists:bdd_test                         PASSED in 2.2s
//feature/library/library_reading_lists:contract_test                    PASSED in 0.5s
//feature/library/library_reading_lists:flow_scope_test                  PASSED in 1.1s
//feature/offline/offline_downloads:architecture_test                    PASSED in 0.2s
//feature/offline/offline_downloads:bdd_test                             PASSED in 2.2s
//feature/offline/offline_downloads:contract_test                        PASSED in 0.5s
//feature/offline/offline_downloads:flow_scope_test                      PASSED in 1.1s
Executed 24 out of 24 tests: 24 tests pass.
```

**FAIL: wave**
