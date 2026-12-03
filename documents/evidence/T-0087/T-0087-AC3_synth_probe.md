# mcgen wave

HEAD `34ba04db`; a throwaway copy (deleted afterwards)

- the copy: 6923 files
- modules (8): teams_list teams_details creators_search help_contact profile_overview settings_privacy settings_accessibility characters_compare

- PASS: mcgen fixtures
- characters_compare (IX) needs hand work before it builds (the engine, its pages, the test env; F-0078)
  - the engine CharactersCompareEngine (lib/src/domain/engine/characters_compare_engine.dart, ADR-0014: pure Dart, integer arithmetic)
  - the domain: models, DTOs, API and repository (fetchRound, submit), RoundSeeds, the analytics file
  - the flow state, the setup bloc, the three pages, their widgets and painters
  - the test env, the contract, flow-scope and architecture tests, and every BDD step (owned stubs)
- PASS: mcgen gen (with analysis) 7 module(s)
- PASS: mcgen wire
- PASS: mcgen buildgen
- PASS: tool/gen.sh on 14 package(s), after wire (ADR-0019)
- PASS: fvm dart pub get --offline
- PASS: bazel build --config=lint (mc_analysis, format)
- PASS: bazel test (uncached)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios
- PASS: bazel test //app/... (the catalogue screen opens every wired flow)
  - //app/wiring/account_wiring:generated_routes_test               (cached) PASSED in 0.3s
  - //app/wiring/account_wiring:routes_test                         (cached) PASSED in 6.4s
  - //app/wiring/app_core:app_layer_test                            (cached) PASSED in 0.8s
  - //app/wiring/app_core:appearance_shell_test                     (cached) PASSED in 1.6s
  - //app/wiring/app_core:boot_test                                 (cached) PASSED in 1.6s
  - //app/wiring/app_core:feature_flags_boot_test                   (cached) PASSED in 1.1s
  - //app/wiring/app_core:flow_results_hardening_test               (cached) PASSED in 4.2s
  - //app/wiring/app_core:flow_results_test                         (cached) PASSED in 2.2s
  - //app/wiring/app_core:formatters_root_test                      (cached) PASSED in 0.5s
  - //app/wiring/app_core:links_and_hooks_test                      (cached) PASSED in 0.7s
  - //app/wiring/app_core:route_nesting_test                        (cached) PASSED in 0.8s
  - //app/wiring/app_core:router_observers_test                     (cached) PASSED in 1.0s
  - //app/wiring/app_core:router_ref_and_scheme_test                (cached) PASSED in 1.0s
  - //app/wiring/app_core:sign_in_guard_router_test                 (cached) PASSED in 2.9s
  - //app/wiring/app_core:sign_in_guard_test                        (cached) PASSED in 0.8s
  - //app/wiring/chronicle_wiring:routes_test                       (cached) PASSED in 1.8s
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.8s
  - //app/mini_client:app_test                                               PASSED in 2.0s
  - //app/mini_client:bdd_test                                               PASSED in 1.3s
  - //app/mini_client:catalogue_test                                         PASSED in 2.9s
  - //app/mini_client:characters_search_route_test                           PASSED in 3.7s
  - //app/mini_client:comic_route_test                                       PASSED in 2.1s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 5.0s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.3s
  - //app/mini_client:not_found_test                                         PASSED in 3.7s
  - //app/mini_client:reading_list_route_test                                PASSED in 4.6s
  - //app/mini_client:search_route_test                                      PASSED in 3.4s
  - //app/mini_client:settings_route_test                                    PASSED in 4.2s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.1s
  - //app/mini_client:store_route_test                                       PASSED in 3.0s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.6s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 1.0s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 0.8s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 1.8s
  - //app/wiring/discovery_wiring:generated_routes_test                      PASSED in 1.0s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 1.2s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.2s
  - //app/wiring/publishing_wiring:generated_routes_test                     PASSED in 0.2s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 1.3s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 0.4s
  - //app/wiring/universe_wiring:routes_test                                 PASSED in 1.6s
- PASS: mcgen gen --check (idempotent)
- PASS: mcgen wire --check
- PASS: mcgen buildgen --check
- PASS: mcgen fixtures --check
- PASS: tool/gen.sh --check on the wave's packages
- PASS: tool/gen.sh --check --all

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated |
|---|---|---|---|---|---|---|---|---|
| teams_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 477 | 0 / 434 | 0 |
| teams_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 624 | 0 / 331 | 0 |
| creators_search | search | yes | yes | clean | 4 / 4 | 10 / 837 | 0 / 492 | 0 |
| help_contact | form_wizard | yes | yes | clean | 3 / 3 | 9 / 593 | 0 / 265 | 0 |
| profile_overview | dashboard | yes | yes | clean | 2 / 2 | 486 / 568 | 215 / 212 | 0 |
| settings_privacy | settings | yes | yes | clean | 2 / 2 | 6 / 164 | 0 / 129 | 0 |
| settings_accessibility | settings | yes | yes | clean | 2 / 2 | 8 / 232 | 0 / 162 | 0 |
| characters_compare | interactive | yes, hand work | - | - | - | - | - | - |

## The tree after the wave (tool/loc)

- packages: 78 (app 10, feature 18, utility 50)
- files.lib: 825
- files.other: 515
- files.test: 735
- generated.bdd: 11890
- generated.freezed: 21426
- generated.go_router: 670
- generated.injectable: 1075
- generated.json: 857
- generated.l10n: 4484
- generated.other: 0
- generated.retrofit: 1459
- packages: 78
- source.hand: 35778
- source.scaffold: 8628
- test.hand: 62393
- test.scaffold: 4294
- tooling: 50549

## Test targets

```
//feature/creators/creators_search:architecture_test                     PASSED in 0.2s
//feature/creators/creators_search:bdd_test                              PASSED in 5.9s
//feature/creators/creators_search:contract_test                         PASSED in 0.4s
//feature/creators/creators_search:flow_scope_test                       PASSED in 2.8s
//feature/help/help_contact:architecture_test                            PASSED in 0.2s
//feature/help/help_contact:bdd_test                                     PASSED in 2.4s
//feature/help/help_contact:flow_scope_test                              PASSED in 1.5s
//feature/profile/profile_overview:architecture_test                     PASSED in 0.3s
//feature/profile/profile_overview:bdd_test                              PASSED in 1.5s
//feature/settings/settings_accessibility:architecture_test              PASSED in 0.2s
//feature/settings/settings_accessibility:bdd_test                       PASSED in 1.1s
//feature/settings/settings_privacy:architecture_test                    PASSED in 0.2s
//feature/settings/settings_privacy:bdd_test                             PASSED in 1.1s
//feature/teams/teams_details:architecture_test                          PASSED in 0.2s
//feature/teams/teams_details:bdd_test                                   PASSED in 1.1s
//feature/teams/teams_details:flow_scope_test                            PASSED in 1.0s
//feature/teams/teams_list:architecture_test                             PASSED in 0.2s
//feature/teams/teams_list:bdd_test                                      PASSED in 1.8s
//feature/teams/teams_list:contract_test                                 PASSED in 0.4s
//feature/teams/teams_list:flow_scope_test                               PASSED in 1.0s
Executed 20 out of 20 tests: 20 tests pass.
```

**PASS: wave**
