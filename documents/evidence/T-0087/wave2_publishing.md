# mcgen wave

HEAD `a5324682`; the checkout

- skipped, interactive (a hand-written engine first, F-0078): comics_reader
- modules (20): comics_list comics_search comics_credits comics_variants comics_release_calendar comics_cast comics_filter_picker series_list series_details series_search series_issues series_progress creators_list creators_details creators_search creators_bibliography stories_list stories_details stories_search stories_arcs

- PASS: mcgen fixtures
- PASS: mcgen gen (with analysis) 20 module(s)
- PASS: mcgen wire
- PASS: mcgen buildgen
- PASS: tool/gen.sh on 27 package(s), after wire (ADR-0019)
- PASS: fvm dart pub get --offline
- PASS: bazel build --config=lint (mc_analysis, format)
- **FAIL**: bazel test (uncached)
```
INFO: Build completed, 1 test FAILED, 72 total actions
//feature/series/series_progress:bdd_test                                FAILED in 1.9s
...
//feature/stories/stories_details:bdd_test                               PASSED in 1.1s
//feature/stories/stories_details:flow_scope_test                        PASSED in 0.9s
//feature/stories/stories_list:architecture_test                         PASSED in 0.2s
//feature/stories/stories_list:bdd_test                                  PASSED in 1.9s
//feature/stories/stories_list:contract_test                             PASSED in 0.3s
//feature/stories/stories_list:flow_scope_test                           PASSED in 1.0s
//feature/stories/stories_search:architecture_test                       PASSED in 0.2s
//feature/stories/stories_search:bdd_test                                PASSED in 5.9s
//feature/stories/stories_search:contract_test                           PASSED in 0.3s
//feature/stories/stories_search:flow_scope_test                         PASSED in 2.8s
//feature/series/series_progress:bdd_test                                FAILED in 1.9s
  /private/tmp/mc-ob-T-0087-engineer/execroot/_main/bazel-out/darwin_arm64-fastbuild/testlogs/feature/series/series_progress/bdd_test/test.log

Executed 71 out of 71 tests: 70 tests pass and 1 fails locally.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
```
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios
- **FAIL**: bazel test //app/... (the catalogue screen opens every wired flow)
```
INFO: Build completed, 1 test FAILED, 486 total actions
//app/mini_client:catalogue_test                                         FAILED in 4.9s
...
//app/wiring/app_core:sign_in_guard_router_test                          PASSED in 2.4s
//app/wiring/app_core:sign_in_guard_test                                 PASSED in 0.4s
//app/wiring/chronicle_wiring:routes_test                                PASSED in 1.5s
//app/wiring/commerce_wiring:routes_test                                 PASSED in 1.8s
//app/wiring/discovery_wiring:routes_test                                PASSED in 1.0s
//app/wiring/library_wiring:routes_test                                  PASSED in 1.5s
//app/wiring/publishing_wiring:generated_routes_test                     PASSED in 0.9s
//app/wiring/publishing_wiring:routes_test                               PASSED in 1.5s
//app/wiring/universe_wiring:generated_routes_test                       PASSED in 0.8s
//app/wiring/universe_wiring:routes_test                                 PASSED in 1.5s
//app/mini_client:catalogue_test                                         FAILED in 4.9s
  /private/tmp/mc-ob-T-0087-engineer/execroot/_main/bazel-out/darwin_arm64-fastbuild/testlogs/app/mini_client/catalogue_test/test.log

Executed 39 out of 39 tests: 38 tests pass and 1 fails locally.
There were tests whose specified size is too big. Use the --test_verbose_timeout_warnings command line option to see which ones these are.
```
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.0s
  - //app/mini_client:app_test                                               PASSED in 2.3s
  - //app/mini_client:bdd_test                                               PASSED in 1.8s
  - //app/mini_client:characters_search_route_test                           PASSED in 3.9s
  - //app/mini_client:comic_route_test                                       PASSED in 2.2s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 5.1s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.2s
  - //app/mini_client:not_found_test                                         PASSED in 3.4s
  - //app/mini_client:reading_list_route_test                                PASSED in 5.4s
  - //app/mini_client:search_route_test                                      PASSED in 4.2s
  - //app/mini_client:settings_route_test                                    PASSED in 3.9s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.5s
  - //app/mini_client:store_route_test                                       PASSED in 2.9s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.1s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test               PASSED in 0.8s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test              PASSED in 0.7s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 6.8s
  - //app/wiring/app_core:app_layer_test                                     PASSED in 0.8s
  - //app/wiring/app_core:appearance_shell_test                              PASSED in 1.3s
  - //app/wiring/app_core:boot_test                                          PASSED in 1.4s
  - //app/wiring/app_core:feature_flags_boot_test                            PASSED in 1.0s
  - //app/wiring/app_core:flow_results_hardening_test                        PASSED in 3.2s
  - //app/wiring/app_core:flow_results_test                                  PASSED in 1.8s
  - //app/wiring/app_core:formatters_root_test                               PASSED in 0.3s
  - //app/wiring/app_core:links_and_hooks_test                               PASSED in 0.6s
  - //app/wiring/app_core:route_nesting_test                                 PASSED in 0.7s
  - //app/wiring/app_core:router_observers_test                              PASSED in 0.9s
  - //app/wiring/app_core:router_ref_and_scheme_test                         PASSED in 0.8s
  - //app/wiring/app_core:sign_in_guard_router_test                          PASSED in 2.4s
  - //app/wiring/app_core:sign_in_guard_test                                 PASSED in 0.4s
  - //app/wiring/chronicle_wiring:routes_test                                PASSED in 1.5s
  - //app/wiring/commerce_wiring:routes_test                                 PASSED in 1.8s
  - //app/wiring/discovery_wiring:routes_test                                PASSED in 1.0s
  - //app/wiring/library_wiring:routes_test                                  PASSED in 1.5s
  - //app/wiring/publishing_wiring:generated_routes_test                     PASSED in 0.9s
  - //app/wiring/publishing_wiring:routes_test                               PASSED in 1.5s
  - //app/wiring/universe_wiring:generated_routes_test                       PASSED in 0.8s
  - //app/wiring/universe_wiring:routes_test                                 PASSED in 1.5s
  - //app/mini_client:catalogue_test                                         FAILED in 4.9s
- PASS: mcgen gen --check (idempotent)
- PASS: mcgen wire --check
- PASS: mcgen buildgen --check
- PASS: mcgen fixtures --check
- PASS: tool/gen.sh --check on the wave's packages
- PASS: tool/gen.sh --check --all

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| comics_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 477 | 0 / 435 | - |
| comics_search | search | yes | yes | clean | 4 / 4 | 10 / 829 | 0 / 491 | - |
| comics_credits | section_detail | yes | yes | clean | 3 / 3 | 11 / 625 | 0 / 332 | - |
| comics_variants | section_detail | yes | yes | clean | 3 / 3 | 11 / 625 | 0 / 332 | - |
| comics_release_calendar | list_detail | yes | yes | clean | 4 / 4 | 8 / 494 | 0 / 447 | - |
| comics_cast | section_detail | yes | yes | clean | 3 / 3 | 11 / 623 | 0 / 329 | - |
| comics_filter_picker | form_wizard | yes | yes | clean | 3 / 3 | 9 / 625 | 0 / 269 | - |
| series_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 474 | 0 / 434 | - |
| series_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 620 | 0 / 379 | - |
| series_search | search | yes | yes | clean | 4 / 4 | 10 / 826 | 0 / 491 | - |
| series_issues | list_detail | yes | yes | clean | 4 / 4 | 8 / 480 | 0 / 435 | - |
| series_progress | dashboard | yes | yes | clean | 1 / 2 | 489 / 580 | 215 / 212 | - |
| creators_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 482 | 0 / 435 | - |
| creators_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 623 | 0 / 392 | - |
| creators_search | search | yes | yes | clean | 4 / 4 | 10 / 837 | 0 / 492 | - |
| creators_bibliography | list_detail | yes | yes | clean | 4 / 4 | 8 / 489 | 0 / 445 | - |
| stories_list | list_detail | yes | yes | clean | 4 / 4 | 8 / 478 | 0 / 435 | - |
| stories_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 622 | 0 / 335 | - |
| stories_search | search | yes | yes | clean | 4 / 4 | 10 / 829 | 0 / 492 | - |
| stories_arcs | list_detail | yes | yes | clean | 4 / 4 | 8 / 475 | 0 / 435 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 881 | 1331 | +450 |
| files.other | 555 | 804 | +249 |
| files.test | 768 | 1021 | +253 |
| generated.bdd | 12191 | 14523 | +2332 |
| generated.freezed | 25502 | 41484 | +15982 |
| generated.go_router | 720 | 1197 | +477 |
| generated.injectable | 1247 | 2296 | +1049 |
| generated.json | 999 | 1441 | +442 |
| generated.l10n | 4737 | 7667 | +2930 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 2083 | 3695 | +1612 |
| packages | 80 | 100 | +20 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 20 | 40 | +20 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 41660 | 43119 | +1459 |
| source.scaffold | 10304 | 22417 | +12113 |
| test.hand | 62145 | 62533 | +388 |
| test.scaffold | 5739 | 13786 | +8047 |
| tooling | 50595 | 50595 | +0 |

## Test targets

```
//feature/comics/comics_cast:architecture_test                           PASSED in 0.2s
//feature/comics/comics_cast:bdd_test                                    PASSED in 1.2s
//feature/comics/comics_cast:flow_scope_test                             PASSED in 0.9s
//feature/comics/comics_credits:architecture_test                        PASSED in 0.2s
//feature/comics/comics_credits:bdd_test                                 PASSED in 1.1s
//feature/comics/comics_credits:flow_scope_test                          PASSED in 0.9s
//feature/comics/comics_filter_picker:architecture_test                  PASSED in 0.2s
//feature/comics/comics_filter_picker:bdd_test                           PASSED in 2.2s
//feature/comics/comics_filter_picker:flow_scope_test                    PASSED in 1.4s
//feature/comics/comics_list:architecture_test                           PASSED in 0.2s
//feature/comics/comics_list:bdd_test                                    PASSED in 2.0s
//feature/comics/comics_list:contract_test                               PASSED in 1.0s
//feature/comics/comics_list:flow_scope_test                             PASSED in 0.9s
//feature/comics/comics_release_calendar:architecture_test               PASSED in 0.2s
//feature/comics/comics_release_calendar:bdd_test                        PASSED in 1.9s
//feature/comics/comics_release_calendar:contract_test                   PASSED in 0.3s
//feature/comics/comics_release_calendar:flow_scope_test                 PASSED in 0.9s
//feature/comics/comics_search:architecture_test                         PASSED in 0.2s
//feature/comics/comics_search:bdd_test                                  PASSED in 6.1s
//feature/comics/comics_search:contract_test                             PASSED in 0.8s
//feature/comics/comics_search:flow_scope_test                           PASSED in 2.8s
//feature/comics/comics_variants:architecture_test                       PASSED in 0.2s
//feature/comics/comics_variants:bdd_test                                PASSED in 1.2s
//feature/comics/comics_variants:flow_scope_test                         PASSED in 0.9s
//feature/creators/creators_bibliography:architecture_test               PASSED in 0.2s
//feature/creators/creators_bibliography:bdd_test                        PASSED in 2.2s
//feature/creators/creators_bibliography:contract_test                   PASSED in 0.7s
//feature/creators/creators_bibliography:flow_scope_test                 PASSED in 1.0s
//feature/creators/creators_details:architecture_test                    PASSED in 0.2s
//feature/creators/creators_details:bdd_test                             PASSED in 1.2s
//feature/creators/creators_details:flow_scope_test                      PASSED in 1.0s
//feature/creators/creators_list:architecture_test                       PASSED in 0.2s
//feature/creators/creators_list:bdd_test                                PASSED in 1.9s
//feature/creators/creators_list:contract_test                           PASSED in 0.3s
//feature/creators/creators_list:flow_scope_test                         PASSED in 1.4s
//feature/creators/creators_search:architecture_test                     PASSED in 0.2s
//feature/creators/creators_search:bdd_test                              PASSED in 6.1s
//feature/creators/creators_search:contract_test                         PASSED in 0.4s
//feature/creators/creators_search:flow_scope_test                       PASSED in 2.9s
//feature/series/series_details:architecture_test                        PASSED in 0.2s
//feature/series/series_details:bdd_test                                 PASSED in 1.2s
//feature/series/series_details:flow_scope_test                          PASSED in 1.0s
//feature/series/series_issues:architecture_test                         PASSED in 0.2s
//feature/series/series_issues:bdd_test                                  PASSED in 2.2s
//feature/series/series_issues:contract_test                             PASSED in 0.5s
//feature/series/series_issues:flow_scope_test                           PASSED in 1.0s
//feature/series/series_list:architecture_test                           PASSED in 0.2s
//feature/series/series_list:bdd_test                                    PASSED in 2.2s
//feature/series/series_list:contract_test                               PASSED in 0.7s
//feature/series/series_list:flow_scope_test                             PASSED in 0.9s
//feature/series/series_progress:architecture_test                       PASSED in 0.2s
//feature/series/series_search:architecture_test                         PASSED in 0.2s
//feature/series/series_search:bdd_test                                  PASSED in 6.0s
//feature/series/series_search:contract_test                             PASSED in 0.9s
//feature/series/series_search:flow_scope_test                           PASSED in 2.8s
//feature/stories/stories_arcs:architecture_test                         PASSED in 0.2s
//feature/stories/stories_arcs:bdd_test                                  PASSED in 2.3s
//feature/stories/stories_arcs:contract_test                             PASSED in 0.7s
//feature/stories/stories_arcs:flow_scope_test                           PASSED in 1.0s
//feature/stories/stories_details:architecture_test                      PASSED in 0.2s
//feature/stories/stories_details:bdd_test                               PASSED in 1.1s
//feature/stories/stories_details:flow_scope_test                        PASSED in 0.9s
//feature/stories/stories_list:architecture_test                         PASSED in 0.2s
//feature/stories/stories_list:bdd_test                                  PASSED in 1.9s
//feature/stories/stories_list:contract_test                             PASSED in 0.3s
//feature/stories/stories_list:flow_scope_test                           PASSED in 1.0s
//feature/stories/stories_search:architecture_test                       PASSED in 0.2s
//feature/stories/stories_search:bdd_test                                PASSED in 5.9s
//feature/stories/stories_search:contract_test                           PASSED in 0.3s
//feature/stories/stories_search:flow_scope_test                         PASSED in 2.8s
//feature/series/series_progress:bdd_test                                FAILED in 1.9s
Executed 71 out of 71 tests: 70 tests pass and 1 fails locally.
```

**FAIL: wave**
