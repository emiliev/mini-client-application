# mcgen wave

HEAD `5671c01b`; the checkout

- modules (10): discovery_home discovery_explore discovery_trending discovery_recommendations notifications_inbox notifications_details help_center help_contact help_glossary system_status

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 10 module(s) (170 s)
- PASS: mcgen wire (3 s)
- PASS: mcgen buildgen (1 s)
- PASS: tool/gen.sh on 17 package(s), after wire (ADR-0019) (155 s)
- PASS: fvm dart pub get --offline (0 s)
- PASS: bazel build --config=lint (mc_analysis, format) (11 s)
- PASS: bazel test (uncached) (15 s)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (10 s)
- PASS: bazel test //app/... (the catalogue screen opens every wired flow) (40 s)
  - //app/mini_client:analytics_screens_test                                 PASSED in 10.0s
  - //app/mini_client:app_test                                               PASSED in 4.7s
  - //app/mini_client:bdd_test                                               PASSED in 3.6s
  - //app/mini_client:catalogue_test                                         PASSED in 21.6s
  - //app/mini_client:characters_search_route_test                           PASSED in 5.6s
  - //app/mini_client:comic_route_test                                       PASSED in 4.3s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 9.9s
  - //app/mini_client:links_after_flow_test                                  PASSED in 2.3s
  - //app/mini_client:not_found_test                                         PASSED in 7.9s
  - //app/mini_client:reading_list_route_test                                PASSED in 8.6s
  - //app/mini_client:search_route_test                                      PASSED in 4.8s
  - //app/mini_client:settings_route_test                                    PASSED in 7.3s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 8.4s
  - //app/mini_client:store_route_test                                       PASSED in 5.2s
  - //app/mini_client:trivia_route_test                                      PASSED in 5.4s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 1.8s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 1.3s
  - //app/wiring/account_wiring:generated_routes_test                        PASSED in 2.2s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 9.9s
  - //app/wiring/app_core:app_layer_test                                     PASSED in 1.5s
  - //app/wiring/app_core:appearance_shell_test                              PASSED in 3.0s
  - //app/wiring/app_core:boot_test                                          PASSED in 1.1s
  - //app/wiring/app_core:feature_flags_boot_test                            PASSED in 1.9s
  - //app/wiring/app_core:flow_results_hardening_test                        PASSED in 2.3s
  - //app/wiring/app_core:flow_results_test                                  PASSED in 4.0s
  - //app/wiring/app_core:formatters_root_test                               PASSED in 0.3s
  - //app/wiring/app_core:links_and_hooks_test                               PASSED in 1.0s
  - //app/wiring/app_core:route_nesting_test                                 PASSED in 1.5s
  - //app/wiring/app_core:router_observers_test                              PASSED in 1.7s
  - //app/wiring/app_core:router_ref_and_scheme_test                         PASSED in 1.7s
  - //app/wiring/app_core:sign_in_guard_router_test                          PASSED in 1.8s
  - //app/wiring/app_core:sign_in_guard_test                                 PASSED in 1.0s
  - //app/wiring/chronicle_wiring:generated_routes_test                      PASSED in 2.0s
  - //app/wiring/chronicle_wiring:routes_test                                PASSED in 2.7s
  - //app/wiring/commerce_wiring:generated_routes_test                       PASSED in 2.5s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 3.5s
  - //app/wiring/discovery_wiring:generated_routes_test                      PASSED in 2.8s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 2.4s
  - //app/wiring/library_wiring:generated_routes_test                        PASSED in 2.4s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 3.0s
  - //app/wiring/publishing_wiring:generated_routes_test                     PASSED in 3.1s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 2.6s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 2.6s
  - //app/wiring/universe_wiring:routes_test                                 PASSED in 3.4s
- PASS: mcgen gen --check (idempotent) (2 s)
- PASS: mcgen wire --check (2 s)
- PASS: mcgen buildgen --check (1 s)
- PASS: mcgen fixtures --check (2 s)
- PASS: tool/gen.sh --check --since 5671c01b (changed packages and their dependents) (196 s)
  - GEN_SINCE 5671c01b: 13 changed package(s), 20 with their dependents, of 153
- PASS: tool/gen.sh --check --all (918 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (10 module(s)) | 11 |
| mcgen gen (with analysis) 10 module(s) | 170 |
| mcgen wire | 3 |
| mcgen buildgen | 1 |
| tool/gen.sh on 17 package(s), after wire (ADR-0019) | 155 |
| fvm dart pub get --offline | 0 |
| bazel build --config=lint (mc_analysis, format) | 11 |
| bazel test (uncached) | 15 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 10 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 40 |
| mcgen gen --check (idempotent) | 2 |
| mcgen wire --check | 2 |
| mcgen buildgen --check | 1 |
| mcgen fixtures --check | 2 |
| tool/gen.sh --check --since 5671c01b (changed packages and their dependents) | 196 |
| tool/gen.sh --check --all | 918 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| discovery_home | dashboard | yes | yes | clean | 2 / 2 | 484 / 550 | 215 / 212 | - |
| discovery_explore | dashboard | yes | yes | clean | 2 / 2 | 488 / 576 | 219 / 212 | - |
| discovery_trending | list_detail | yes | yes | clean | 4 / 4 | 8 / 482 | 0 / 439 | - |
| discovery_recommendations | list_detail | yes | yes | clean | 4 / 4 | 8 / 499 | 0 / 448 | - |
| notifications_inbox | list_detail | yes | yes | clean | 4 / 4 | 8 / 485 | 0 / 439 | - |
| notifications_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 636 | 0 / 392 | - |
| help_center | search | yes | yes | clean | 4 / 4 | 10 / 827 | 0 / 491 | - |
| help_contact | form_wizard | yes | yes | clean | 3 / 3 | 9 / 593 | 0 / 265 | - |
| help_glossary | list_detail | yes | yes | clean | 4 / 4 | 8 / 480 | 0 / 435 | - |
| system_status | section_detail | yes | yes | clean | 3 / 3 | 11 / 630 | 0 / 382 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 2017 | 2248 | +231 |
| files.other | 1241 | 1361 | +120 |
| files.test | 1422 | 1556 | +134 |
| generated.bdd | 18152 | 19355 | +1203 |
| generated.fixtures | 23157 | 23157 | +0 |
| generated.freezed | 62027 | 68973 | +6946 |
| generated.go_router | 1981 | 2214 | +233 |
| generated.injectable | 4006 | 4538 | +532 |
| generated.json | 2023 | 2191 | +168 |
| generated.l10n | 12290 | 13801 | +1511 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 5621 | 6215 | +594 |
| packages | 134 | 144 | +10 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 74 | 84 | +10 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 35309 | 36827 | +1518 |
| source.scaffold | 38946 | 44704 | +5758 |
| test.hand | 65675 | 66597 | +922 |
| test.scaffold | 25581 | 29296 | +3715 |
| tooling | 51674 | 51674 | +0 |

## Test targets

```
//feature/discovery/discovery_explore:architecture_test                  PASSED in 0.3s
//feature/discovery/discovery_explore:bdd_test                           PASSED in 3.8s
//feature/discovery/discovery_home:architecture_test                     PASSED in 0.3s
//feature/discovery/discovery_home:bdd_test                              PASSED in 4.9s
//feature/discovery/discovery_recommendations:architecture_test          PASSED in 0.3s
//feature/discovery/discovery_recommendations:bdd_test                   PASSED in 7.3s
//feature/discovery/discovery_recommendations:contract_test              PASSED in 0.4s
//feature/discovery/discovery_recommendations:flow_scope_test            PASSED in 2.6s
//feature/discovery/discovery_trending:architecture_test                 PASSED in 0.3s
//feature/discovery/discovery_trending:bdd_test                          PASSED in 7.3s
//feature/discovery/discovery_trending:contract_test                     PASSED in 0.9s
//feature/discovery/discovery_trending:flow_scope_test                   PASSED in 3.3s
//feature/help/help_center:architecture_test                             PASSED in 0.2s
//feature/help/help_center:bdd_test                                      PASSED in 11.4s
//feature/help/help_center:contract_test                                 PASSED in 0.5s
//feature/help/help_center:flow_scope_test                               PASSED in 5.4s
//feature/help/help_contact:architecture_test                            PASSED in 0.3s
//feature/help/help_contact:bdd_test                                     PASSED in 7.9s
//feature/help/help_contact:flow_scope_test                              PASSED in 4.2s
//feature/help/help_glossary:architecture_test                           PASSED in 0.3s
//feature/help/help_glossary:bdd_test                                    PASSED in 6.3s
//feature/help/help_glossary:contract_test                               PASSED in 0.8s
//feature/help/help_glossary:flow_scope_test                             PASSED in 2.9s
//feature/notifications/notifications_details:architecture_test          PASSED in 0.3s
//feature/notifications/notifications_details:bdd_test                   PASSED in 3.2s
//feature/notifications/notifications_details:flow_scope_test            PASSED in 1.9s
//feature/notifications/notifications_inbox:architecture_test            PASSED in 0.3s
//feature/notifications/notifications_inbox:bdd_test                     PASSED in 7.7s
//feature/notifications/notifications_inbox:contract_test                PASSED in 0.8s
//feature/notifications/notifications_inbox:flow_scope_test              PASSED in 2.1s
//feature/system/system_status:architecture_test                         PASSED in 0.3s
//feature/system/system_status:bdd_test                                  PASSED in 4.3s
//feature/system/system_status:flow_scope_test                           PASSED in 2.6s
Executed 33 out of 33 tests: 33 tests pass.
```

**PASS: wave**
