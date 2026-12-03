# mcgen wave

HEAD `c5167531`; the checkout

- skipped, interactive (a hand-written engine first, F-0078): characters_relationships characters_gallery characters_compare locations_map
- modules (9): characters_powers characters_appearances characters_timeline teams_list teams_details teams_roster teams_builder locations_list locations_details

- PASS: mcgen fixtures
- PASS: mcgen gen (with analysis) 9 module(s)
- PASS: mcgen wire
- PASS: mcgen buildgen
- PASS: tool/gen.sh on 16 package(s), after wire (ADR-0019)
- PASS: fvm dart pub get --offline
- PASS: bazel build --config=lint (mc_analysis, format)
- PASS: bazel test (uncached)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios
- PASS: bazel test //app/... (the catalogue screen opens every wired flow)
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.5s
  - //app/mini_client:app_test                                               PASSED in 2.2s
  - //app/mini_client:bdd_test                                               PASSED in 1.4s
  - //app/mini_client:catalogue_test                                         PASSED in 3.0s
  - //app/mini_client:characters_search_route_test                           PASSED in 4.0s
  - //app/mini_client:comic_route_test                                       PASSED in 2.1s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 4.5s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.6s
  - //app/mini_client:not_found_test                                         PASSED in 3.6s
  - //app/mini_client:reading_list_route_test                                PASSED in 4.7s
  - //app/mini_client:search_route_test                                      PASSED in 4.1s
  - //app/mini_client:settings_route_test                                    PASSED in 3.7s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.3s
  - //app/mini_client:store_route_test                                       PASSED in 2.8s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.4s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 1.0s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 0.8s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 7.1s
  - //app/wiring/app_core:app_layer_test                                     PASSED in 1.0s
  - //app/wiring/app_core:appearance_shell_test                              PASSED in 1.4s
  - //app/wiring/app_core:boot_test                                          PASSED in 1.3s
  - //app/wiring/app_core:feature_flags_boot_test                            PASSED in 1.0s
  - //app/wiring/app_core:flow_results_hardening_test                        PASSED in 3.6s
  - //app/wiring/app_core:flow_results_test                                  PASSED in 1.8s
  - //app/wiring/app_core:formatters_root_test                               PASSED in 0.3s
  - //app/wiring/app_core:links_and_hooks_test                               PASSED in 0.5s
  - //app/wiring/app_core:route_nesting_test                                 PASSED in 0.8s
  - //app/wiring/app_core:router_observers_test                              PASSED in 1.0s
  - //app/wiring/app_core:router_ref_and_scheme_test                         PASSED in 0.9s
  - //app/wiring/app_core:sign_in_guard_router_test                          PASSED in 2.5s
  - //app/wiring/app_core:sign_in_guard_test                                 PASSED in 0.5s
  - //app/wiring/chronicle_wiring:routes_test                                PASSED in 1.4s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 1.9s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 1.0s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.5s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 1.7s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 0.9s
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
| characters_powers | section_detail | yes | yes | clean | 3 / 3 | 11 / 622 | 0 / 388 | - |
| characters_appearances | list_detail | yes | yes | clean | 4 / 4 | 8 / 499 | 0 / 445 | - |
| characters_timeline | section_detail | yes | yes | clean | 3 / 3 | 11 / 622 | 0 / 397 | - |
| teams_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 477 | 0 / 434 | - |
| teams_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 624 | 0 / 331 | - |
| teams_roster | section_detail | yes | yes | clean | 3 / 3 | 11 / 624 | 0 / 378 | - |
| teams_builder | form_wizard | yes | yes | clean | 3 / 3 | 9 / 593 | 0 / 265 | - |
| locations_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 485 | 0 / 438 | - |
| locations_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 625 | 0 / 394 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 682 | 875 | +193 |
| files.other | 443 | 555 | +112 |
| files.test | 655 | 768 | +113 |
| generated.bdd | 11189 | 12191 | +1002 |
| generated.freezed | 18209 | 25502 | +7293 |
| generated.go_router | 504 | 720 | +216 |
| generated.injectable | 771 | 1247 | +476 |
| generated.json | 781 | 999 | +218 |
| generated.l10n | 3474 | 4737 | +1263 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 1189 | 2083 | +894 |
| packages | 71 | 80 | +9 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 11 | 20 | +9 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 36798 | 37276 | +478 |
| source.scaffold | 5133 | 10304 | +5171 |
| test.hand | 62034 | 62145 | +111 |
| test.scaffold | 2269 | 5739 | +3470 |
| tooling | 50568 | 50568 | +0 |

## Test targets

```
//feature/characters/characters_appearances:architecture_test            PASSED in 0.2s
//feature/characters/characters_appearances:bdd_test                     PASSED in 2.1s
//feature/characters/characters_appearances:contract_test                PASSED in 0.6s
//feature/characters/characters_appearances:flow_scope_test              PASSED in 1.0s
//feature/characters/characters_powers:architecture_test                 PASSED in 0.2s
//feature/characters/characters_powers:bdd_test                          PASSED in 1.3s
//feature/characters/characters_powers:flow_scope_test                   PASSED in 1.0s
//feature/characters/characters_timeline:architecture_test               PASSED in 0.2s
//feature/characters/characters_timeline:bdd_test                        PASSED in 1.3s
//feature/characters/characters_timeline:flow_scope_test                 PASSED in 1.2s
//feature/locations/locations_details:architecture_test                  PASSED in 0.2s
//feature/locations/locations_details:bdd_test                           PASSED in 1.4s
//feature/locations/locations_details:flow_scope_test                    PASSED in 1.2s
//feature/locations/locations_list:architecture_test                     PASSED in 0.2s
//feature/locations/locations_list:bdd_test                              PASSED in 1.9s
//feature/locations/locations_list:contract_test                         PASSED in 0.5s
//feature/locations/locations_list:flow_scope_test                       PASSED in 1.1s
//feature/teams/teams_builder:architecture_test                          PASSED in 0.2s
//feature/teams/teams_builder:bdd_test                                   PASSED in 2.3s
//feature/teams/teams_builder:flow_scope_test                            PASSED in 1.4s
//feature/teams/teams_details:architecture_test                          PASSED in 0.2s
//feature/teams/teams_details:bdd_test                                   PASSED in 1.2s
//feature/teams/teams_details:flow_scope_test                            PASSED in 0.9s
//feature/teams/teams_list:architecture_test                             PASSED in 0.2s
//feature/teams/teams_list:bdd_test                                      PASSED in 1.8s
//feature/teams/teams_list:contract_test                                 PASSED in 0.5s
//feature/teams/teams_list:flow_scope_test                               PASSED in 1.2s
//feature/teams/teams_roster:architecture_test                           PASSED in 0.2s
//feature/teams/teams_roster:bdd_test                                    PASSED in 1.2s
//feature/teams/teams_roster:flow_scope_test                             PASSED in 1.0s
Executed 30 out of 30 tests: 30 tests pass.
```

**PASS: wave**
