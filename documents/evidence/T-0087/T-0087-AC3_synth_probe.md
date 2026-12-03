# mcgen wave

HEAD `9f1926b1`; a throwaway copy (deleted afterwards)

- the copy: 6627 files
- modules (7): teams_list teams_details creators_search help_contact profile_overview settings_privacy characters_compare

- PASS: mcgen fixtures
- characters_compare needs hand work before it builds:
  - the engine CharactersCompareEngine (lib/src/domain/engine/characters_compare_engine.dart, ADR-0014: pure Dart, integer arithmetic)
  - the domain: models, DTOs, API and repository (fetchRound, submit), RoundSeeds, the analytics file
  - the flow state, the setup bloc, the three pages, their widgets and painters
  - the test env, the contract, flow-scope and architecture tests, and every BDD step (owned stubs)
- PASS: mcgen gen (with analysis) 6 module(s)
- PASS: mcgen wire
- PASS: mcgen buildgen
- PASS: fvm dart pub get --offline
- PASS: bazel build --config=lint (mc_analysis, format)
- PASS: bazel test (uncached)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios
- **FAIL**: bazel test //app/... (the catalogue screen opens every wired flow)
```
ERROR: /private/tmp/mc-wave-copy-ezYi9W/app/wiring/discovery_wiring/BUILD.bazel:122:13: Analyzing Dart sources of //app/wiring/discovery_wiring:generated_routes_test against summaries failed: (Exit 1): dartaotruntime failed: error executing DartAnalyze command (from aspects [@@ai_rules_dart+//dart/private:analyze_pkg_staging.bzl%dart_analyze_package_staging, @@ai_rules_dart+//dart/private:dart_analyzer_summary.bzl%dart_analyzer_summary, @@ai_rules_dart+//dart/private:dart_analyze_aspect.bzl%dart_analyze] on flutter_test rule target //app/wiring/discovery_wiring:generated_routes_test) external/ai_rules_flutter++flutter+flutter_darwin-arm64/dart-sdk/bin/dartaotruntime bazel-out/darwin_arm64-opt-exec/bin/external/ai_rules_dart+/dart/private/tools/analyzer_summary.aot ... (remaining 1 argument skipped)
   info - app/wiring/discovery_wiring/test/generated_routes_test.dart:6:8 - The import of 'package:discovery_wiring/src/routes/discovery_generated_routes.dart' is unnecessary because all of the used elements are also provided by the import of 'package:discovery_wiring/discovery_wiring.dart'. Try removing the import directive. - unnecessary_import
...
//app/wiring/app_core:sign_in_guard_test                        (cached) PASSED in 1.1s
//app/wiring/chronicle_wiring:routes_test                       (cached) PASSED in 2.1s
//app/wiring/commerce_wiring:routes_test                        (cached) PASSED in 2.9s
//app/wiring/discovery_wiring:generated_routes_test             (cached) PASSED in 1.6s
//app/wiring/discovery_wiring:routes_test                       (cached) PASSED in 1.7s
//app/wiring/library_wiring:routes_test                         (cached) PASSED in 3.2s
//app/wiring/publishing_wiring:generated_routes_test            (cached) PASSED in 0.5s
//app/wiring/publishing_wiring:routes_test                      (cached) PASSED in 2.1s
//app/wiring/universe_wiring:generated_routes_test              (cached) PASSED in 0.5s
//app/wiring/universe_wiring:routes_test                        (cached) PASSED in 2.2s

Executed 0 out of 41 tests: 41 tests pass.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
All tests passed but there were other errors during the build.
```
  - //app/mini_client:analytics_screens_test                        (cached) PASSED in 4.5s
  - //app/mini_client:app_test                                      (cached) PASSED in 2.3s
  - //app/mini_client:bdd_test                                      (cached) PASSED in 1.7s
  - //app/mini_client:catalogue_test                                (cached) PASSED in 2.5s
  - //app/mini_client:characters_search_route_test                  (cached) PASSED in 3.8s
  - //app/mini_client:comic_route_test                              (cached) PASSED in 3.0s
  - //app/mini_client:deep_link_back_stack_test                     (cached) PASSED in 4.5s
  - //app/mini_client:links_after_flow_test                         (cached) PASSED in 2.0s
  - //app/mini_client:not_found_test                                (cached) PASSED in 4.3s
  - //app/mini_client:reading_list_route_test                       (cached) PASSED in 5.2s
  - //app/mini_client:search_route_test                             (cached) PASSED in 4.3s
  - //app/mini_client:settings_route_test                           (cached) PASSED in 4.1s
  - //app/mini_client:sign_in_guard_app_test                        (cached) PASSED in 6.4s
  - //app/mini_client:store_route_test                              (cached) PASSED in 3.6s
  - //app/mini_client:trivia_route_test                             (cached) PASSED in 3.9s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test      (cached) PASSED in 1.5s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test     (cached) PASSED in 1.6s
  - //app/wiring/account_wiring:generated_routes_test               (cached) PASSED in 0.6s
  - //app/wiring/account_wiring:routes_test                         (cached) PASSED in 10.2s
  - //app/wiring/app_core:app_layer_test                            (cached) PASSED in 1.8s
  - //app/wiring/app_core:appearance_shell_test                     (cached) PASSED in 3.2s
  - //app/wiring/app_core:boot_test                                 (cached) PASSED in 2.9s
  - //app/wiring/app_core:feature_flags_boot_test                   (cached) PASSED in 2.1s
  - //app/wiring/app_core:flow_results_hardening_test               (cached) PASSED in 7.9s
  - //app/wiring/app_core:flow_results_test                         (cached) PASSED in 4.4s
  - //app/wiring/app_core:formatters_root_test                      (cached) PASSED in 1.0s
  - //app/wiring/app_core:links_and_hooks_test                      (cached) PASSED in 1.1s
  - //app/wiring/app_core:route_nesting_test                        (cached) PASSED in 1.7s
  - //app/wiring/app_core:router_observers_test                     (cached) PASSED in 2.2s
  - //app/wiring/app_core:router_ref_and_scheme_test                (cached) PASSED in 1.6s
  - //app/wiring/app_core:sign_in_guard_router_test                 (cached) PASSED in 5.8s
  - //app/wiring/app_core:sign_in_guard_test                        (cached) PASSED in 1.1s
  - //app/wiring/chronicle_wiring:routes_test                       (cached) PASSED in 2.1s
  - //app/wiring/commerce_wiring:routes_test                        (cached) PASSED in 2.9s
  - //app/wiring/discovery_wiring:generated_routes_test             (cached) PASSED in 1.6s
  - //app/wiring/discovery_wiring:routes_test                       (cached) PASSED in 1.7s
  - //app/wiring/library_wiring:routes_test                         (cached) PASSED in 3.2s
  - //app/wiring/publishing_wiring:generated_routes_test            (cached) PASSED in 0.5s
  - //app/wiring/publishing_wiring:routes_test                      (cached) PASSED in 2.1s
  - //app/wiring/universe_wiring:generated_routes_test              (cached) PASSED in 0.5s
  - //app/wiring/universe_wiring:routes_test                        (cached) PASSED in 2.2s
- PASS: mcgen gen --check (idempotent)
- PASS: mcgen wire --check
- PASS: mcgen buildgen --check
- PASS: mcgen fixtures --check

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated |
|---|---|---|---|---|---|---|---|---|
| teams_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 477 | 0 / 434 | 0 |
| teams_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 624 | 0 / 331 | 0 |
| creators_search | search | yes | yes | clean | 4 / 4 | 10 / 837 | 0 / 492 | 0 |
| help_contact | form_wizard | yes | yes | clean | 3 / 3 | 9 / 593 | 0 / 265 | 0 |
| profile_overview | dashboard | yes | yes | clean | 2 / 2 | 486 / 568 | 215 / 212 | 0 |
| settings_privacy | settings | yes | yes | clean | 2 / 2 | 6 / 164 | 0 / 129 | 0 |
| characters_compare | interactive | yes, hand work | - | - | - | - | - | - |

## Test targets

```
//feature/creators/creators_search:architecture_test                     PASSED in 0.4s
//feature/creators/creators_search:bdd_test                              PASSED in 5.9s
//feature/creators/creators_search:contract_test                         PASSED in 0.7s
//feature/creators/creators_search:flow_scope_test                       PASSED in 2.9s
//feature/help/help_contact:architecture_test                            PASSED in 0.4s
//feature/help/help_contact:bdd_test                                     PASSED in 2.1s
//feature/help/help_contact:flow_scope_test                              PASSED in 1.9s
//feature/profile/profile_overview:architecture_test                     PASSED in 0.3s
//feature/profile/profile_overview:bdd_test                              PASSED in 2.0s
//feature/settings/settings_privacy:architecture_test                    PASSED in 0.4s
//feature/settings/settings_privacy:bdd_test                             PASSED in 1.4s
//feature/teams/teams_details:architecture_test                          PASSED in 0.3s
//feature/teams/teams_details:bdd_test                                   PASSED in 1.7s
//feature/teams/teams_details:flow_scope_test                            PASSED in 1.2s
//feature/teams/teams_list:architecture_test                             PASSED in 0.3s
//feature/teams/teams_list:bdd_test                                      PASSED in 2.7s
//feature/teams/teams_list:contract_test                                 PASSED in 0.6s
//feature/teams/teams_list:flow_scope_test                               PASSED in 1.5s
Executed 18 out of 18 tests: 18 tests pass.
```

**FAIL: wave**
