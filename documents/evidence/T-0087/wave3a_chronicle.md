# mcgen wave

HEAD `9c47405f`; the checkout

- skipped, interactive (a hand-written engine first, F-0078): events_crossover_map trivia_daily timelines_explorer
- modules (7): events_list events_details events_search events_chronology events_participants news_feed news_article

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 7 module(s) (137 s)
- PASS: mcgen wire (2 s)
- PASS: mcgen buildgen (1 s)
- PASS: tool/gen.sh on 14 package(s), after wire (ADR-0019) (147 s)
- PASS: fvm dart pub get --offline (1 s)
- PASS: bazel build --config=lint (mc_analysis, format) (6 s)
- PASS: bazel test (uncached) (8 s)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (8 s)
- PASS: bazel test //app/... (the catalogue screen opens every wired flow) (22 s)
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.4s
  - //app/mini_client:app_test                                               PASSED in 2.5s
  - //app/mini_client:bdd_test                                               PASSED in 1.4s
  - //app/mini_client:catalogue_test                                         PASSED in 6.0s
  - //app/mini_client:characters_search_route_test                           PASSED in 4.3s
  - //app/mini_client:comic_route_test                                       PASSED in 2.4s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 5.4s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.2s
  - //app/mini_client:not_found_test                                         PASSED in 3.3s
  - //app/mini_client:reading_list_route_test                                PASSED in 5.5s
  - //app/mini_client:search_route_test                                      PASSED in 4.0s
  - //app/mini_client:settings_route_test                                    PASSED in 4.0s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.8s
  - //app/mini_client:store_route_test                                       PASSED in 2.9s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.5s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 1.2s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 0.9s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 7.5s
  - //app/wiring/app_core:app_layer_test                                     PASSED in 0.6s
  - //app/wiring/app_core:appearance_shell_test                              PASSED in 1.3s
  - //app/wiring/app_core:boot_test                                          PASSED in 1.0s
  - //app/wiring/app_core:feature_flags_boot_test                            PASSED in 0.7s
  - //app/wiring/app_core:flow_results_hardening_test                        PASSED in 3.5s
  - //app/wiring/app_core:flow_results_test                                  PASSED in 2.1s
  - //app/wiring/app_core:formatters_root_test                               PASSED in 0.4s
  - //app/wiring/app_core:links_and_hooks_test                               PASSED in 0.7s
  - //app/wiring/app_core:route_nesting_test                                 PASSED in 0.8s
  - //app/wiring/app_core:router_observers_test                              PASSED in 1.0s
  - //app/wiring/app_core:router_ref_and_scheme_test                         PASSED in 0.9s
  - //app/wiring/app_core:sign_in_guard_router_test                          PASSED in 2.7s
  - //app/wiring/app_core:sign_in_guard_test                                 PASSED in 0.6s
  - //app/wiring/chronicle_wiring:generated_routes_test                      PASSED in 1.0s
  - //app/wiring/chronicle_wiring:routes_test                                PASSED in 1.7s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 1.8s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 1.0s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.7s
  - //app/wiring/publishing_wiring:generated_routes_test                     PASSED in 1.9s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 1.8s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 1.3s
  - //app/wiring/universe_wiring:routes_test                                 PASSED in 1.9s
- PASS: mcgen gen --check (idempotent) (1 s)
- PASS: mcgen wire --check (2 s)
- PASS: mcgen buildgen --check (1 s)
- PASS: mcgen fixtures --check (1 s)
- PASS: tool/gen.sh --check on the wave's packages (152 s)
- PASS: tool/gen.sh --check --all (568 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (7 module(s)) | 7 |
| mcgen gen (with analysis) 7 module(s) | 137 |
| mcgen wire | 2 |
| mcgen buildgen | 1 |
| tool/gen.sh on 14 package(s), after wire (ADR-0019) | 147 |
| fvm dart pub get --offline | 1 |
| bazel build --config=lint (mc_analysis, format) | 6 |
| bazel test (uncached) | 8 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 8 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 22 |
| mcgen gen --check (idempotent) | 1 |
| mcgen wire --check | 2 |
| mcgen buildgen --check | 1 |
| mcgen fixtures --check | 1 |
| tool/gen.sh --check on the wave's packages | 152 |
| tool/gen.sh --check --all | 568 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| events_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 479 | 0 / 435 | - |
| events_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 633 | 0 / 379 | - |
| events_search | search | yes | yes | clean | 4 / 4 | 10 / 831 | 0 / 491 | - |
| events_chronology | list_detail | yes | yes | clean | 4 / 4 | 8 / 483 | 0 / 438 | - |
| events_participants | section_detail | yes | yes | clean | 3 / 3 | 11 / 638 | 0 / 391 | - |
| news_feed | list_detail | yes | yes | clean | 4 / 4 | 8 / 482 | 0 / 434 | - |
| news_article | section_detail | yes | yes | clean | 3 / 3 | 11 / 630 | 0 / 382 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1306 | 1464 | +158 |
| files.other | 832 | 923 | +91 |
| files.test | 1019 | 1112 | +93 |
| generated.bdd | 14523 | 15332 | +809 |
| generated.fixtures | 12265 | 12265 | +0 |
| generated.freezed | 41484 | 47558 | +6074 |
| generated.go_router | 1200 | 1369 | +169 |
| generated.injectable | 2329 | 2705 | +376 |
| generated.json | 1441 | 1622 | +181 |
| generated.l10n | 7667 | 8645 | +978 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 3695 | 4372 | +677 |
| packages | 100 | 107 | +7 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 40 | 47 | +7 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 31867 | 32238 | +371 |
| source.scaffold | 22505 | 26681 | +4176 |
| test.hand | 63344 | 63666 | +322 |
| test.scaffold | 13786 | 16736 | +2950 |
| tooling | 50992 | 50992 | +0 |

## Test targets

```
//feature/events/events_chronology:architecture_test                     PASSED in 0.2s
//feature/events/events_chronology:bdd_test                              PASSED in 2.2s
//feature/events/events_chronology:contract_test                         PASSED in 0.5s
//feature/events/events_chronology:flow_scope_test                       PASSED in 1.0s
//feature/events/events_details:architecture_test                        PASSED in 0.3s
//feature/events/events_details:bdd_test                                 PASSED in 1.3s
//feature/events/events_details:flow_scope_test                          PASSED in 1.1s
//feature/events/events_list:architecture_test                           PASSED in 0.2s
//feature/events/events_list:bdd_test                                    PASSED in 2.1s
//feature/events/events_list:contract_test                               PASSED in 0.5s
//feature/events/events_list:flow_scope_test                             PASSED in 1.1s
//feature/events/events_participants:architecture_test                   PASSED in 0.2s
//feature/events/events_participants:bdd_test                            PASSED in 1.3s
//feature/events/events_participants:flow_scope_test                     PASSED in 0.9s
//feature/events/events_search:architecture_test                         PASSED in 0.2s
//feature/events/events_search:bdd_test                                  PASSED in 5.7s
//feature/events/events_search:contract_test                             PASSED in 0.5s
//feature/events/events_search:flow_scope_test                           PASSED in 2.7s
//feature/news/news_article:architecture_test                            PASSED in 0.2s
//feature/news/news_article:bdd_test                                     PASSED in 1.2s
//feature/news/news_article:flow_scope_test                              PASSED in 0.9s
//feature/news/news_feed:architecture_test                               PASSED in 0.2s
//feature/news/news_feed:bdd_test                                        PASSED in 1.9s
//feature/news/news_feed:contract_test                                   PASSED in 0.5s
//feature/news/news_feed:flow_scope_test                                 PASSED in 1.1s
Executed 25 out of 25 tests: 25 tests pass.
```

**PASS: wave**
