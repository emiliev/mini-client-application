# mcgen wave

HEAD `16b93224`; the checkout

- modules (10): store_catalog store_product_details store_checkout store_orders store_order_details store_promotions community_reviews community_review_compose community_comments community_leaderboard

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 10 module(s) (282 s)
- PASS: mcgen wire (8 s)
- PASS: mcgen buildgen (5 s)
- PASS: tool/gen.sh on 17 package(s), after wire (ADR-0019) (237 s)
- PASS: fvm dart pub get --offline (1 s)
- PASS: bazel build --config=lint (mc_analysis, format) (2 s)
- PASS: bazel test (uncached) (14 s)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (2 s)
- PASS: bazel test //app/... (the catalogue screen opens every wired flow) (2 s)
  - //app/mini_client:analytics_screens_test                        (cached) PASSED in 5.5s
  - //app/mini_client:app_test                                      (cached) PASSED in 2.2s
  - //app/mini_client:bdd_test                                      (cached) PASSED in 2.1s
  - //app/mini_client:catalogue_test                                (cached) PASSED in 13.2s
  - //app/mini_client:characters_search_route_test                  (cached) PASSED in 3.8s
  - //app/mini_client:comic_route_test                              (cached) PASSED in 2.3s
  - //app/mini_client:deep_link_back_stack_test                     (cached) PASSED in 4.7s
  - //app/mini_client:links_after_flow_test                         (cached) PASSED in 1.4s
  - //app/mini_client:not_found_test                                (cached) PASSED in 3.6s
  - //app/mini_client:reading_list_route_test                       (cached) PASSED in 5.2s
  - //app/mini_client:search_route_test                             (cached) PASSED in 4.4s
  - //app/mini_client:settings_route_test                           (cached) PASSED in 6.7s
  - //app/mini_client:sign_in_guard_app_test                        (cached) PASSED in 6.2s
  - //app/mini_client:store_route_test                              (cached) PASSED in 3.7s
  - //app/mini_client:trivia_route_test                             (cached) PASSED in 4.2s
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test      (cached) PASSED in 1.3s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test     (cached) PASSED in 1.0s
  - //app/wiring/account_wiring:generated_routes_test               (cached) PASSED in 1.6s
  - //app/wiring/account_wiring:routes_test                         (cached) PASSED in 7.6s
  - //app/wiring/app_core:app_layer_test                            (cached) PASSED in 0.8s
  - //app/wiring/app_core:appearance_shell_test                     (cached) PASSED in 1.0s
  - //app/wiring/app_core:boot_test                                 (cached) PASSED in 2.0s
  - //app/wiring/app_core:feature_flags_boot_test                   (cached) PASSED in 1.1s
  - //app/wiring/app_core:flow_results_hardening_test               (cached) PASSED in 4.1s
  - //app/wiring/app_core:flow_results_test                         (cached) PASSED in 2.0s
  - //app/wiring/app_core:formatters_root_test                      (cached) PASSED in 0.4s
  - //app/wiring/app_core:links_and_hooks_test                      (cached) PASSED in 0.6s
  - //app/wiring/app_core:route_nesting_test                        (cached) PASSED in 1.0s
  - //app/wiring/app_core:router_observers_test                     (cached) PASSED in 0.6s
  - //app/wiring/app_core:router_ref_and_scheme_test                (cached) PASSED in 1.2s
  - //app/wiring/app_core:sign_in_guard_router_test                 (cached) PASSED in 2.7s
  - //app/wiring/app_core:sign_in_guard_test                        (cached) PASSED in 1.0s
  - //app/wiring/chronicle_wiring:generated_routes_test             (cached) PASSED in 1.7s
  - //app/wiring/chronicle_wiring:routes_test                       (cached) PASSED in 1.9s
  - //app/wiring/commerce_wiring:generated_routes_test              (cached) PASSED in 1.7s
  - //app/wiring/commerce_wiring:routes_test                        (cached) PASSED in 2.1s
  - //app/wiring/discovery_wiring:routes_test                       (cached) PASSED in 1.6s
  - //app/wiring/library_wiring:generated_routes_test               (cached) PASSED in 1.5s
  - //app/wiring/library_wiring:routes_test                         (cached) PASSED in 1.7s
  - //app/wiring/publishing_wiring:generated_routes_test            (cached) PASSED in 1.8s
  - //app/wiring/publishing_wiring:routes_test                      (cached) PASSED in 2.1s
  - //app/wiring/universe_wiring:generated_routes_test              (cached) PASSED in 1.6s
  - //app/wiring/universe_wiring:routes_test                        (cached) PASSED in 2.0s
- PASS: mcgen gen --check (idempotent) (3 s)
- PASS: mcgen wire --check (3 s)
- PASS: mcgen buildgen --check (2 s)
- PASS: mcgen fixtures --check (2 s)
- PASS: tool/gen.sh --check --since 6c1d52ca (changed packages and their dependents) (805 s)
  - GEN_SINCE 6c1d52ca: 18 changed package(s), 111 with their dependents, of 143
- PASS: tool/gen.sh --check --all (1060 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (10 module(s)) | 19 |
| mcgen gen (with analysis) 10 module(s) | 282 |
| mcgen wire | 8 |
| mcgen buildgen | 5 |
| tool/gen.sh on 17 package(s), after wire (ADR-0019) | 237 |
| fvm dart pub get --offline | 1 |
| bazel build --config=lint (mc_analysis, format) | 2 |
| bazel test (uncached) | 14 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 2 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 2 |
| mcgen gen --check (idempotent) | 3 |
| mcgen wire --check | 3 |
| mcgen buildgen --check | 2 |
| mcgen fixtures --check | 2 |
| tool/gen.sh --check --since 6c1d52ca (changed packages and their dependents) | 805 |
| tool/gen.sh --check --all | 1060 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| store_catalog | list_detail | yes | yes | clean | 4 / 4 | 8 / 482 | 0 / 435 | - |
| store_product_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 636 | 0 / 397 | - |
| store_checkout | form_wizard | yes | yes | clean | 3 / 3 | 9 / 600 | 0 / 266 | - |
| store_orders | list_detail | yes | yes | clean | 4 / 4 | 8 / 485 | 0 / 438 | - |
| store_order_details | section_detail | yes | yes | clean | 3 / 3 | 11 / 636 | 0 / 350 | - |
| store_promotions | list_detail | yes | yes | clean | 4 / 4 | 8 / 487 | 0 / 438 | - |
| community_reviews | list_detail | yes | yes | clean | 4 / 4 | 8 / 484 | 0 / 438 | - |
| community_review_compose | form_wizard | yes | yes | clean | 3 / 3 | 9 / 636 | 0 / 269 | - |
| community_comments | list_detail | yes | yes | clean | 4 / 4 | 8 / 485 | 0 / 439 | - |
| community_leaderboard | list_detail | yes | yes | clean | 4 / 4 | 8 / 490 | 0 / 445 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1809 | 2017 | +208 |
| files.other | 1122 | 1241 | +119 |
| files.test | 1298 | 1422 | +124 |
| generated.bdd | 16893 | 18152 | +1259 |
| generated.fixtures | 23157 | 23157 | +0 |
| generated.freezed | 55276 | 62027 | +6751 |
| generated.go_router | 1752 | 1981 | +229 |
| generated.injectable | 3489 | 4006 | +517 |
| generated.json | 1812 | 2023 | +211 |
| generated.l10n | 10794 | 12290 | +1496 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 4955 | 5621 | +666 |
| packages | 124 | 134 | +10 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 64 | 74 | +10 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 34755 | 35309 | +554 |
| source.scaffold | 33525 | 38946 | +5421 |
| test.hand | 65186 | 65675 | +489 |
| test.scaffold | 21666 | 25581 | +3915 |
| tooling | 51674 | 51674 | +0 |

## Test targets

```
//feature/community/community_comments:architecture_test                 PASSED in 0.2s
//feature/community/community_comments:bdd_test                          PASSED in 5.6s
//feature/community/community_comments:contract_test                     PASSED in 0.6s
//feature/community/community_comments:flow_scope_test                   PASSED in 2.9s
//feature/community/community_leaderboard:architecture_test              PASSED in 0.3s
//feature/community/community_leaderboard:bdd_test                       PASSED in 4.9s
//feature/community/community_leaderboard:contract_test                  PASSED in 0.9s
//feature/community/community_leaderboard:flow_scope_test                PASSED in 2.3s
//feature/community/community_review_compose:architecture_test           PASSED in 0.3s
//feature/community/community_review_compose:bdd_test                    PASSED in 5.4s
//feature/community/community_review_compose:flow_scope_test             PASSED in 3.0s
//feature/community/community_reviews:architecture_test                  PASSED in 0.2s
//feature/community/community_reviews:bdd_test                           PASSED in 5.3s
//feature/community/community_reviews:contract_test                      PASSED in 0.5s
//feature/community/community_reviews:flow_scope_test                    PASSED in 2.3s
//feature/store/store_catalog:architecture_test                          PASSED in 0.3s
//feature/store/store_catalog:bdd_test                                   PASSED in 4.9s
//feature/store/store_catalog:contract_test                              PASSED in 1.0s
//feature/store/store_catalog:flow_scope_test                            PASSED in 2.9s
//feature/store/store_checkout:architecture_test                         PASSED in 0.2s
//feature/store/store_checkout:bdd_test                                  PASSED in 6.8s
//feature/store/store_checkout:flow_scope_test                           PASSED in 3.4s
//feature/store/store_order_details:architecture_test                    PASSED in 0.3s
//feature/store/store_order_details:bdd_test                             PASSED in 3.1s
//feature/store/store_order_details:flow_scope_test                      PASSED in 1.9s
//feature/store/store_orders:architecture_test                           PASSED in 0.4s
//feature/store/store_orders:bdd_test                                    PASSED in 5.9s
//feature/store/store_orders:contract_test                               PASSED in 1.0s
//feature/store/store_orders:flow_scope_test                             PASSED in 2.6s
//feature/store/store_product_details:architecture_test                  PASSED in 0.3s
//feature/store/store_product_details:bdd_test                           PASSED in 3.1s
//feature/store/store_product_details:flow_scope_test                    PASSED in 2.2s
//feature/store/store_promotions:architecture_test                       PASSED in 0.3s
//feature/store/store_promotions:bdd_test                                PASSED in 5.8s
//feature/store/store_promotions:contract_test                           PASSED in 1.1s
//feature/store/store_promotions:flow_scope_test                         PASSED in 2.7s
Executed 36 out of 36 tests: 36 tests pass.
```

**PASS: wave**
