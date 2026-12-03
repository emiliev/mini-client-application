# mcgen wave

HEAD `1d3c5206`; the checkout

- modules (14): events_list events_details events_search events_chronology events_participants news_feed news_article library_favourites library_reading_lists library_collections library_collection_stats library_history offline_downloads insights_reading_stats

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 14 module(s) (160 s)
- PASS: mcgen wire (2 s)
- PASS: mcgen buildgen (2 s)
- PASS: tool/gen.sh on 21 package(s), after wire (ADR-0019) (87 s)
- PASS: fvm dart pub get --offline (0 s)
- PASS: bazel build --config=lint (mc_analysis, format) (2 s)
- PASS: bazel test (uncached) (8 s)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (2 s)
- PASS: bazel test //app/... (the catalogue screen opens every wired flow) (1 s)
  - //app/mini_client:analytics_screens_test                        (cached) PASSED in 4.1s
  - //app/mini_client:app_test                                      (cached) PASSED in 2.0s
  - //app/mini_client:bdd_test                                      (cached) PASSED in 1.5s
  - //app/mini_client:catalogue_test                                (cached) PASSED in 9.0s
  - //app/mini_client:characters_search_route_test                  (cached) PASSED in 3.9s
  - //app/mini_client:comic_route_test                              (cached) PASSED in 2.3s
  - //app/mini_client:deep_link_back_stack_test                     (cached) PASSED in 5.0s
  - //app/mini_client:links_after_flow_test                         (cached) PASSED in 1.3s
  - //app/mini_client:not_found_test                                (cached) PASSED in 3.8s
  - //app/mini_client:reading_list_route_test                       (cached) PASSED in 4.6s
  - //app/mini_client:search_route_test                             (cached) PASSED in 3.7s
  - //app/mini_client:settings_route_test                           (cached) PASSED in 4.3s
  - //app/mini_client:sign_in_guard_app_test                        (cached) PASSED in 6.8s
  - //app/mini_client:store_route_test                              (cached) PASSED in 3.1s
  - //app/mini_client:trivia_route_test                             (cached) PASSED in 3.6s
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
  - //app/wiring/library_wiring:generated_routes_test               (cached) PASSED in 1.2s
  - //app/wiring/library_wiring:routes_test                         (cached) PASSED in 1.3s
  - //app/wiring/publishing_wiring:generated_routes_test            (cached) PASSED in 1.5s
  - //app/wiring/publishing_wiring:routes_test                      (cached) PASSED in 1.5s
  - //app/wiring/universe_wiring:generated_routes_test              (cached) PASSED in 1.3s
  - //app/wiring/universe_wiring:routes_test                        (cached) PASSED in 2.0s
- PASS: mcgen gen --check (idempotent) (2 s)
- PASS: mcgen wire --check (2 s)
- PASS: mcgen buildgen --check (1 s)
- PASS: mcgen fixtures --check (1 s)
- PASS: tool/gen.sh --check on the wave's packages (206 s)
- PASS: tool/gen.sh --check --all (620 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (14 module(s)) | 13 |
| mcgen gen (with analysis) 14 module(s) | 160 |
| mcgen wire | 2 |
| mcgen buildgen | 2 |
| tool/gen.sh on 21 package(s), after wire (ADR-0019) | 87 |
| fvm dart pub get --offline | 0 |
| bazel build --config=lint (mc_analysis, format) | 2 |
| bazel test (uncached) | 8 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 2 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 1 |
| mcgen gen --check (idempotent) | 2 |
| mcgen wire --check | 2 |
| mcgen buildgen --check | 1 |
| mcgen fixtures --check | 1 |
| tool/gen.sh --check on the wave's packages | 206 |
| tool/gen.sh --check --all | 620 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| events_list | list_detail | kept | yes | clean | 4 / 4 | 8 / 479 | 0 / 435 | - |
| events_details | section_detail | kept | yes | clean | 3 / 3 | 11 / 633 | 0 / 379 | - |
| events_search | search | kept | yes | clean | 4 / 4 | 10 / 831 | 0 / 491 | - |
| events_chronology | list_detail | kept | yes | clean | 4 / 4 | 8 / 483 | 0 / 438 | - |
| events_participants | section_detail | kept | yes | clean | 3 / 3 | 11 / 638 | 0 / 391 | - |
| news_feed | list_detail | kept | yes | clean | 4 / 4 | 8 / 482 | 0 / 434 | - |
| news_article | section_detail | kept | yes | clean | 3 / 3 | 11 / 630 | 0 / 382 | - |
| library_favourites | list_detail | kept | yes | clean | 4 / 4 | 8 / 489 | 0 / 441 | - |
| library_reading_lists | list_detail | kept | yes | clean | 4 / 4 | 8 / 487 | 0 / 445 | - |
| library_collections | list_detail | kept | yes | clean | 4 / 4 | 8 / 487 | 0 / 439 | - |
| library_collection_stats | dashboard | kept | yes | clean | 2 / 2 | 492 / 591 | 223 / 215 | - |
| library_history | list_detail | kept | yes | clean | 4 / 4 | 8 / 479 | 0 / 436 | - |
| offline_downloads | list_detail | kept | yes | clean | 4 / 4 | 8 / 484 | 0 / 438 | - |
| insights_reading_stats | dashboard | kept | yes | clean | 2 / 2 | 492 / 592 | 219 / 213 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1634 | 1634 | +0 |
| files.other | 1017 | 1017 | +0 |
| files.test | 1208 | 1208 | +0 |
| generated.bdd | 16171 | 16171 | +0 |
| generated.fixtures | 15340 | 15340 | +0 |
| generated.freezed | 52313 | 52313 | +0 |
| generated.go_router | 1526 | 1526 | +0 |
| generated.injectable | 3086 | 3086 | +0 |
| generated.json | 1738 | 1738 | +0 |
| generated.l10n | 9614 | 9614 | +0 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 4686 | 4686 | +0 |
| packages | 114 | 114 | +0 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 54 | 54 | +0 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 33646 | 33646 | +0 |
| source.scaffold | 30290 | 30290 | +0 |
| test.hand | 64450 | 64450 | +0 |
| test.scaffold | 19363 | 19363 | +0 |
| tooling | 51028 | 51028 | +0 |

## Test targets

```
//feature/events/events_chronology:architecture_test                     PASSED in 0.2s
//feature/events/events_chronology:bdd_test                              PASSED in 2.2s
//feature/events/events_chronology:contract_test                         PASSED in 0.6s
//feature/events/events_chronology:flow_scope_test                       PASSED in 1.1s
//feature/events/events_details:architecture_test                        PASSED in 0.2s
//feature/events/events_details:bdd_test                                 PASSED in 1.2s
//feature/events/events_details:flow_scope_test                          PASSED in 1.3s
//feature/events/events_list:architecture_test                           PASSED in 0.2s
//feature/events/events_list:bdd_test                                    PASSED in 2.1s
//feature/events/events_list:contract_test                               PASSED in 0.3s
//feature/events/events_list:flow_scope_test                             PASSED in 1.0s
//feature/events/events_participants:architecture_test                   PASSED in 0.2s
//feature/events/events_participants:bdd_test                            PASSED in 1.3s
//feature/events/events_participants:flow_scope_test                     PASSED in 0.9s
//feature/events/events_search:architecture_test                         PASSED in 0.2s
//feature/events/events_search:bdd_test                                  PASSED in 6.1s
//feature/events/events_search:contract_test                             PASSED in 0.6s
//feature/events/events_search:flow_scope_test                           PASSED in 2.9s
//feature/insights/insights_reading_stats:architecture_test              PASSED in 0.2s
//feature/insights/insights_reading_stats:bdd_test                       PASSED in 1.4s
//feature/library/library_collection_stats:architecture_test             PASSED in 0.2s
//feature/library/library_collection_stats:bdd_test                      PASSED in 1.4s
//feature/library/library_collections:architecture_test                  PASSED in 0.2s
//feature/library/library_collections:bdd_test                           PASSED in 2.2s
//feature/library/library_collections:contract_test                      PASSED in 0.5s
//feature/library/library_collections:flow_scope_test                    PASSED in 1.0s
//feature/library/library_favourites:architecture_test                   PASSED in 0.2s
//feature/library/library_favourites:bdd_test                            PASSED in 2.2s
//feature/library/library_favourites:contract_test                       PASSED in 0.6s
//feature/library/library_favourites:flow_scope_test                     PASSED in 1.0s
//feature/library/library_history:architecture_test                      PASSED in 0.2s
//feature/library/library_history:bdd_test                               PASSED in 2.1s
//feature/library/library_history:contract_test                          PASSED in 0.6s
//feature/library/library_history:flow_scope_test                        PASSED in 1.0s
//feature/library/library_reading_lists:architecture_test                PASSED in 0.2s
//feature/library/library_reading_lists:bdd_test                         PASSED in 2.0s
//feature/library/library_reading_lists:contract_test                    PASSED in 0.5s
//feature/library/library_reading_lists:flow_scope_test                  PASSED in 1.0s
//feature/news/news_article:architecture_test                            PASSED in 0.2s
//feature/news/news_article:bdd_test                                     PASSED in 1.3s
//feature/news/news_article:flow_scope_test                              PASSED in 1.0s
//feature/news/news_feed:architecture_test                               PASSED in 0.2s
//feature/news/news_feed:bdd_test                                        PASSED in 2.1s
//feature/news/news_feed:contract_test                                   PASSED in 0.3s
//feature/news/news_feed:flow_scope_test                                 PASSED in 1.0s
//feature/offline/offline_downloads:architecture_test                    PASSED in 0.2s
//feature/offline/offline_downloads:bdd_test                             PASSED in 2.2s
//feature/offline/offline_downloads:contract_test                        PASSED in 0.6s
//feature/offline/offline_downloads:flow_scope_test                      PASSED in 1.0s
Executed 49 out of 49 tests: 49 tests pass.
```

**PASS: wave**
