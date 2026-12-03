# mcgen wave

HEAD `95c07e50`; the checkout

- modules (29): characters_powers characters_appearances comics_credits comics_cast comics_release_calendar characters_timeline comics_list creators_details creators_bibliography comics_filter_picker comics_variants series_issues comics_search series_details creators_search creators_list series_search locations_list stories_details locations_details stories_arcs series_progress teams_details series_list teams_builder stories_list stories_search teams_roster teams_list

- PASS: mcgen fixtures
- PASS: mcgen gen (with analysis) 29 module(s)
- PASS: mcgen wire
- PASS: mcgen buildgen
- PASS: tool/gen.sh on 36 package(s), after wire (ADR-0019)
- PASS: fvm dart pub get --offline
- PASS: bazel build --config=lint (mc_analysis, format)
- PASS: bazel test (uncached)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios
- PASS: bazel test //app/... (the catalogue screen opens every wired flow)
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.3s
  - //app/mini_client:app_test                                               PASSED in 2.3s
  - //app/mini_client:bdd_test                                               PASSED in 1.4s
  - //app/mini_client:catalogue_test                                         PASSED in 5.8s
  - //app/mini_client:characters_search_route_test                           PASSED in 3.9s
  - //app/mini_client:comic_route_test                                       PASSED in 2.2s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 4.8s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.2s
  - //app/mini_client:not_found_test                                         PASSED in 3.6s
  - //app/mini_client:reading_list_route_test                                PASSED in 5.4s
  - //app/mini_client:search_route_test                                      PASSED in 4.1s
  - //app/mini_client:settings_route_test                                    PASSED in 4.0s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.5s
  - //app/mini_client:store_route_test                                       PASSED in 3.0s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.4s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 1.0s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 0.8s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 7.4s
  - //app/wiring/app_core:app_layer_test                                     PASSED in 0.7s
  - //app/wiring/app_core:appearance_shell_test                              PASSED in 1.8s
  - //app/wiring/app_core:boot_test                                          PASSED in 1.4s
  - //app/wiring/app_core:feature_flags_boot_test                            PASSED in 1.0s
  - //app/wiring/app_core:flow_results_hardening_test                        PASSED in 3.8s
  - //app/wiring/app_core:flow_results_test                                  PASSED in 2.3s
  - //app/wiring/app_core:formatters_root_test                               PASSED in 0.5s
  - //app/wiring/app_core:links_and_hooks_test                               PASSED in 0.7s
  - //app/wiring/app_core:route_nesting_test                                 PASSED in 0.9s
  - //app/wiring/app_core:router_observers_test                              PASSED in 1.0s
  - //app/wiring/app_core:router_ref_and_scheme_test                         PASSED in 1.0s
  - //app/wiring/app_core:sign_in_guard_router_test                          PASSED in 2.7s
  - //app/wiring/app_core:sign_in_guard_test                                 PASSED in 0.6s
  - //app/wiring/chronicle_wiring:routes_test                                PASSED in 1.7s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 1.7s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 1.3s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.9s
  - //app/wiring/publishing_wiring:generated_routes_test                     PASSED in 1.5s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 1.7s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 1.3s
  - //app/wiring/universe_wiring:routes_test                                 PASSED in 1.9s
- PASS: mcgen gen --check (idempotent)
- PASS: mcgen wire --check
- PASS: mcgen buildgen --check
- PASS: mcgen fixtures --check
- PASS: tool/gen.sh --check on the wave's packages
- PASS: tool/gen.sh --check --all

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| characters_powers | section_detail | kept | yes | clean | 3 / 3 | 11 / 630 | 0 / 388 | - |
| characters_appearances | list_detail | kept | yes | clean | 4 / 4 | 8 / 499 | 0 / 445 | - |
| comics_credits | section_detail | kept | yes | clean | 3 / 3 | 11 / 633 | 0 / 332 | - |
| comics_cast | section_detail | kept | yes | clean | 3 / 3 | 11 / 631 | 0 / 329 | - |
| comics_release_calendar | list_detail | kept | yes | clean | 4 / 4 | 8 / 494 | 0 / 447 | - |
| characters_timeline | section_detail | kept | yes | clean | 3 / 3 | 11 / 630 | 0 / 397 | - |
| comics_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 477 | 0 / 435 | - |
| creators_details | section_detail | kept | yes | clean | 3 / 3 | 11 / 631 | 0 / 392 | - |
| creators_bibliography | list_detail | kept | yes | clean | 4 / 4 | 8 / 489 | 0 / 445 | - |
| comics_filter_picker | form_wizard | kept | yes | clean | 3 / 3 | 9 / 625 | 0 / 269 | - |
| comics_variants | section_detail | kept | yes | clean | 3 / 3 | 11 / 633 | 0 / 332 | - |
| series_issues | list_detail | kept | yes | clean | 4 / 4 | 8 / 480 | 0 / 435 | - |
| comics_search | search | kept | yes | clean | 4 / 4 | 10 / 829 | 0 / 491 | - |
| series_details | section_detail | kept | yes | clean | 3 / 3 | 11 / 628 | 0 / 379 | - |
| creators_search | search | kept | yes | clean | 4 / 4 | 10 / 837 | 0 / 492 | - |
| creators_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 482 | 0 / 435 | - |
| series_search | search | kept | yes | clean | 4 / 4 | 10 / 826 | 0 / 491 | - |
| locations_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 485 | 0 / 438 | - |
| stories_details | section_detail | kept | yes | clean | 3 / 3 | 11 / 630 | 0 / 335 | - |
| locations_details | section_detail | kept | yes | clean | 3 / 3 | 11 / 633 | 0 / 394 | - |
| stories_arcs | list_detail | kept | yes | clean | 4 / 4 | 8 / 475 | 0 / 435 | - |
| series_progress | dashboard | kept | yes | clean | 2 / 2 | 489 / 580 | 215 / 212 | - |
| teams_details | section_detail | kept | yes | clean | 3 / 3 | 11 / 632 | 0 / 331 | - |
| series_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 474 | 0 / 434 | - |
| teams_builder | form_wizard | kept | yes | clean | 3 / 3 | 9 / 593 | 0 / 265 | - |
| stories_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 478 | 0 / 435 | - |
| stories_search | search | kept | yes | clean | 4 / 4 | 10 / 829 | 0 / 492 | - |
| teams_roster | section_detail | kept | yes | clean | 3 / 3 | 11 / 632 | 0 / 378 | - |
| teams_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 477 | 0 / 434 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1331 | 1331 | +0 |
| files.other | 804 | 804 | +0 |
| files.test | 1021 | 1021 | +0 |
| generated.bdd | 14523 | 14523 | +0 |
| generated.freezed | 41484 | 41484 | +0 |
| generated.go_router | 1200 | 1200 | +0 |
| generated.injectable | 2329 | 2329 | +0 |
| generated.json | 1441 | 1441 | +0 |
| generated.l10n | 7667 | 7667 | +0 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 3695 | 3695 | +0 |
| packages | 100 | 100 | +0 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 40 | 40 | +0 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 43236 | 43236 | +0 |
| source.scaffold | 22505 | 22505 | +0 |
| test.hand | 63601 | 63601 | +0 |
| test.scaffold | 13786 | 13786 | +0 |
| tooling | 50957 | 50957 | +0 |

## Test targets

```
//feature/characters/characters_appearances:architecture_test            PASSED in 0.2s
//feature/characters/characters_appearances:bdd_test                     PASSED in 2.2s
//feature/characters/characters_appearances:contract_test                PASSED in 0.3s
//feature/characters/characters_appearances:flow_scope_test              PASSED in 1.0s
//feature/characters/characters_powers:architecture_test                 PASSED in 0.2s
//feature/characters/characters_powers:bdd_test                          PASSED in 1.2s
//feature/characters/characters_powers:flow_scope_test                   PASSED in 0.9s
//feature/characters/characters_timeline:architecture_test               PASSED in 0.2s
//feature/characters/characters_timeline:bdd_test                        PASSED in 1.2s
//feature/characters/characters_timeline:flow_scope_test                 PASSED in 0.9s
//feature/comics/comics_cast:architecture_test                           PASSED in 0.2s
//feature/comics/comics_cast:bdd_test                                    PASSED in 1.2s
//feature/comics/comics_cast:flow_scope_test                             PASSED in 1.0s
//feature/comics/comics_credits:architecture_test                        PASSED in 0.2s
//feature/comics/comics_credits:bdd_test                                 PASSED in 1.2s
//feature/comics/comics_credits:flow_scope_test                          PASSED in 0.9s
//feature/comics/comics_filter_picker:architecture_test                  PASSED in 0.2s
//feature/comics/comics_filter_picker:bdd_test                           PASSED in 2.3s
//feature/comics/comics_filter_picker:flow_scope_test                    PASSED in 1.4s
//feature/comics/comics_list:architecture_test                           PASSED in 0.2s
//feature/comics/comics_list:bdd_test                                    PASSED in 2.1s
//feature/comics/comics_list:contract_test                               PASSED in 0.3s
//feature/comics/comics_list:flow_scope_test                             PASSED in 1.0s
//feature/comics/comics_release_calendar:architecture_test               PASSED in 0.2s
//feature/comics/comics_release_calendar:bdd_test                        PASSED in 2.2s
//feature/comics/comics_release_calendar:contract_test                   PASSED in 0.3s
//feature/comics/comics_release_calendar:flow_scope_test                 PASSED in 1.0s
//feature/comics/comics_search:architecture_test                         PASSED in 0.3s
//feature/comics/comics_search:bdd_test                                  PASSED in 6.1s
//feature/comics/comics_search:contract_test                             PASSED in 0.3s
//feature/comics/comics_search:flow_scope_test                           PASSED in 2.9s
//feature/comics/comics_variants:architecture_test                       PASSED in 0.3s
//feature/comics/comics_variants:bdd_test                                PASSED in 1.1s
//feature/comics/comics_variants:flow_scope_test                         PASSED in 0.9s
//feature/creators/creators_bibliography:architecture_test               PASSED in 0.2s
//feature/creators/creators_bibliography:bdd_test                        PASSED in 2.3s
//feature/creators/creators_bibliography:contract_test                   PASSED in 0.3s
//feature/creators/creators_bibliography:flow_scope_test                 PASSED in 1.0s
//feature/creators/creators_details:architecture_test                    PASSED in 0.3s
//feature/creators/creators_details:bdd_test                             PASSED in 1.2s
//feature/creators/creators_details:flow_scope_test                      PASSED in 0.9s
//feature/creators/creators_list:architecture_test                       PASSED in 0.3s
//feature/creators/creators_list:bdd_test                                PASSED in 2.0s
//feature/creators/creators_list:contract_test                           PASSED in 0.3s
//feature/creators/creators_list:flow_scope_test                         PASSED in 1.0s
//feature/creators/creators_search:architecture_test                     PASSED in 0.3s
//feature/creators/creators_search:bdd_test                              PASSED in 5.9s
//feature/creators/creators_search:contract_test                         PASSED in 0.3s
//feature/creators/creators_search:flow_scope_test                       PASSED in 2.9s
//feature/locations/locations_details:architecture_test                  PASSED in 0.3s
//feature/locations/locations_details:bdd_test                           PASSED in 1.2s
//feature/locations/locations_details:flow_scope_test                    PASSED in 0.9s
//feature/locations/locations_list:architecture_test                     PASSED in 0.2s
//feature/locations/locations_list:bdd_test                              PASSED in 2.2s
//feature/locations/locations_list:contract_test                         PASSED in 0.3s
//feature/locations/locations_list:flow_scope_test                       PASSED in 1.0s
//feature/series/series_details:architecture_test                        PASSED in 0.3s
//feature/series/series_details:bdd_test                                 PASSED in 1.3s
//feature/series/series_details:flow_scope_test                          PASSED in 1.0s
//feature/series/series_issues:architecture_test                         PASSED in 0.3s
//feature/series/series_issues:bdd_test                                  PASSED in 2.2s
//feature/series/series_issues:contract_test                             PASSED in 0.3s
//feature/series/series_issues:flow_scope_test                           PASSED in 1.0s
//feature/series/series_list:architecture_test                           PASSED in 0.2s
//feature/series/series_list:bdd_test                                    PASSED in 2.3s
//feature/series/series_list:contract_test                               PASSED in 0.3s
//feature/series/series_list:flow_scope_test                             PASSED in 1.0s
//feature/series/series_progress:architecture_test                       PASSED in 0.3s
//feature/series/series_progress:bdd_test                                PASSED in 1.3s
//feature/series/series_search:architecture_test                         PASSED in 0.2s
//feature/series/series_search:bdd_test                                  PASSED in 5.7s
//feature/series/series_search:contract_test                             PASSED in 0.5s
//feature/series/series_search:flow_scope_test                           PASSED in 2.8s
//feature/stories/stories_arcs:architecture_test                         PASSED in 0.3s
//feature/stories/stories_arcs:bdd_test                                  PASSED in 2.0s
//feature/stories/stories_arcs:contract_test                             PASSED in 0.3s
//feature/stories/stories_arcs:flow_scope_test                           PASSED in 1.0s
//feature/stories/stories_details:architecture_test                      PASSED in 0.3s
//feature/stories/stories_details:bdd_test                               PASSED in 1.2s
//feature/stories/stories_details:flow_scope_test                        PASSED in 0.9s
//feature/stories/stories_list:architecture_test                         PASSED in 0.3s
//feature/stories/stories_list:bdd_test                                  PASSED in 2.0s
//feature/stories/stories_list:contract_test                             PASSED in 0.3s
//feature/stories/stories_list:flow_scope_test                           PASSED in 1.0s
//feature/stories/stories_search:architecture_test                       PASSED in 0.2s
//feature/stories/stories_search:bdd_test                                PASSED in 5.5s
//feature/stories/stories_search:contract_test                           PASSED in 0.3s
//feature/stories/stories_search:flow_scope_test                         PASSED in 2.8s
//feature/teams/teams_builder:architecture_test                          PASSED in 0.3s
//feature/teams/teams_builder:bdd_test                                   PASSED in 2.3s
//feature/teams/teams_builder:flow_scope_test                            PASSED in 1.4s
//feature/teams/teams_details:architecture_test                          PASSED in 0.2s
//feature/teams/teams_details:bdd_test                                   PASSED in 1.1s
//feature/teams/teams_details:flow_scope_test                            PASSED in 0.9s
//feature/teams/teams_list:architecture_test                             PASSED in 0.3s
//feature/teams/teams_list:bdd_test                                      PASSED in 2.0s
//feature/teams/teams_list:contract_test                                 PASSED in 0.3s
//feature/teams/teams_list:flow_scope_test                               PASSED in 1.0s
//feature/teams/teams_roster:architecture_test                           PASSED in 0.3s
//feature/teams/teams_roster:bdd_test                                    PASSED in 1.2s
//feature/teams/teams_roster:flow_scope_test                             PASSED in 1.0s
Executed 101 out of 101 tests: 101 tests pass.
```

**PASS: wave**
