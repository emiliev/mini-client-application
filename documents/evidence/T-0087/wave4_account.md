# mcgen wave

HEAD `7a92c5c3`; the checkout

- modules (10): profile_overview profile_avatar_picker profile_achievements settings_accessibility settings_notifications settings_language settings_privacy developer_menu developer_feature_flags developer_network_inspector

- PASS: mcgen fixtures (1 s)
- PASS: mcgen gen (with analysis) 10 module(s) (124 s)
- PASS: mcgen wire (2 s)
- PASS: mcgen buildgen (1 s)
- PASS: tool/gen.sh on 17 package(s), after wire (ADR-0019) (117 s)
- PASS: fvm dart pub get --offline (0 s)
- PASS: bazel build --config=lint (mc_analysis, format) (6 s)
- PASS: bazel test (uncached) (3 s)
- PASS: bazel build --config=sim //app/mini_client:mini_client_ios (4 s)
- PASS: bazel test //app/... (the catalogue screen opens every wired flow) (14 s)
  - //app/sandbox/universe_sandbox:universe_sandbox_links_test      (cached) PASSED in 0.9s
  - //app/sandbox/universe_sandbox:universe_sandbox_router_test     (cached) PASSED in 1.0s
  - //app/wiring/app_core:app_layer_test                            (cached) PASSED in 0.6s
  - //app/wiring/app_core:appearance_shell_test                     (cached) PASSED in 1.3s
  - //app/wiring/app_core:boot_test                                 (cached) PASSED in 1.0s
  - //app/wiring/app_core:feature_flags_boot_test                   (cached) PASSED in 0.7s
  - //app/wiring/app_core:flow_results_hardening_test               (cached) PASSED in 2.6s
  - //app/wiring/app_core:flow_results_test                         (cached) PASSED in 1.9s
  - //app/wiring/app_core:formatters_root_test                      (cached) PASSED in 0.3s
  - //app/wiring/app_core:links_and_hooks_test                      (cached) PASSED in 0.4s
  - //app/wiring/app_core:route_nesting_test                        (cached) PASSED in 0.6s
  - //app/wiring/app_core:router_observers_test                     (cached) PASSED in 0.7s
  - //app/wiring/app_core:router_ref_and_scheme_test                (cached) PASSED in 0.7s
  - //app/wiring/app_core:sign_in_guard_router_test                 (cached) PASSED in 1.5s
  - //app/wiring/app_core:sign_in_guard_test                        (cached) PASSED in 0.4s
  - //app/wiring/chronicle_wiring:generated_routes_test             (cached) PASSED in 1.1s
  - //app/wiring/chronicle_wiring:routes_test                       (cached) PASSED in 1.6s
  - //app/wiring/commerce_wiring:routes_test                        (cached) PASSED in 1.8s
  - //app/wiring/discovery_wiring:routes_test                       (cached) PASSED in 0.9s
  - //app/wiring/library_wiring:generated_routes_test               (cached) PASSED in 1.3s
  - //app/wiring/library_wiring:routes_test                         (cached) PASSED in 1.7s
  - //app/wiring/publishing_wiring:generated_routes_test            (cached) PASSED in 1.8s
  - //app/wiring/publishing_wiring:routes_test                      (cached) PASSED in 1.7s
  - //app/wiring/universe_wiring:generated_routes_test              (cached) PASSED in 1.4s
  - //app/wiring/universe_wiring:routes_test                        (cached) PASSED in 1.9s
  - //app/mini_client:analytics_screens_test                                 PASSED in 4.4s
  - //app/mini_client:app_test                                               PASSED in 2.0s
  - //app/mini_client:bdd_test                                               PASSED in 1.4s
  - //app/mini_client:catalogue_test                                         PASSED in 10.4s
  - //app/mini_client:characters_search_route_test                           PASSED in 3.8s
  - //app/mini_client:comic_route_test                                       PASSED in 2.3s
  - //app/mini_client:deep_link_back_stack_test                              PASSED in 5.0s
  - //app/mini_client:links_after_flow_test                                  PASSED in 1.2s
  - //app/mini_client:not_found_test                                         PASSED in 3.7s
  - //app/mini_client:reading_list_route_test                                PASSED in 5.3s
  - //app/mini_client:search_route_test                                      PASSED in 3.6s
  - //app/mini_client:settings_route_test                                    PASSED in 3.5s
  - //app/mini_client:sign_in_guard_app_test                                 PASSED in 6.7s
  - //app/mini_client:store_route_test                                       PASSED in 2.7s
  - //app/mini_client:trivia_route_test                                      PASSED in 3.7s
  - //app/wiring/account_wiring:generated_routes_test                        PASSED in 1.1s
  - //app/wiring/account_wiring:routes_test                                  PASSED in 6.5s
- PASS: mcgen gen --check (idempotent) (2 s)
- PASS: mcgen wire --check (1 s)
- PASS: mcgen buildgen --check (2 s)
- PASS: mcgen fixtures --check (1 s)
- PASS: tool/gen.sh --check --since 4bc53185a7 (changed packages and their dependents) (667 s)
  - GEN_SINCE 4bc53185a7ea24beb0c0c488ba0a29fe6a6a4d2c: tool/gen/bin/gen.dart changed, checking all 133 packages
- PASS: tool/gen.sh --check --all (678 s)

## Wall-clock time per step (seconds)

| step | s |
|---|---|
| mcgen fixtures | 1 |
| mcgen spec synth (10 module(s)) | 10 |
| mcgen gen (with analysis) 10 module(s) | 124 |
| mcgen wire | 2 |
| mcgen buildgen | 1 |
| tool/gen.sh on 17 package(s), after wire (ADR-0019) | 117 |
| fvm dart pub get --offline | 0 |
| bazel build --config=lint (mc_analysis, format) | 6 |
| bazel test (uncached) | 3 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 4 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 14 |
| mcgen gen --check (idempotent) | 2 |
| mcgen wire --check | 1 |
| mcgen buildgen --check | 2 |
| mcgen fixtures --check | 1 |
| tool/gen.sh --check --since 4bc53185a7 (changed packages and their dependents) | 667 |
| tool/gen.sh --check --all | 678 |

## Per module

| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |
|---|---|---|---|---|---|---|---|---|
| profile_overview | dashboard | yes | yes | clean | 2 / 2 | 486 / 568 | 215 / 212 | - |
| profile_avatar_picker | section_detail | yes | yes | clean | 3 / 3 | 11 / 626 | 0 / 396 | - |
| profile_achievements | list_detail | yes | yes | clean | 4 / 4 | 8 / 495 | 0 / 441 | - |
| settings_accessibility | settings | yes | yes | clean | 2 / 2 | 8 / 232 | 0 / 162 | - |
| settings_notifications | settings | yes | yes | clean | 2 / 2 | 6 / 171 | 0 / 136 | - |
| settings_language | settings | yes | yes | clean | 2 / 2 | 6 / 152 | 0 / 118 | - |
| settings_privacy | settings | yes | yes | clean | 2 / 2 | 6 / 164 | 0 / 129 | - |
| developer_menu | settings | yes | yes | clean | 2 / 2 | 6 / 161 | 0 / 132 | - |
| developer_feature_flags | settings | yes | yes | clean | 2 / 2 | 6 / 158 | 0 / 125 | - |
| developer_network_inspector | list_detail | yes | yes | clean | 4 / 4 | 8 / 508 | 0 / 452 | - |

## The tree before and after the wave (tool/loc)

| class | before | after | change |
|---|---|---|---|
| files.lib | 1634 | 1809 | +175 |
| files.other | 1024 | 1111 | +87 |
| files.test | 1208 | 1298 | +90 |
| generated.bdd | 16171 | 16893 | +722 |
| generated.fixtures | 17083 | 17083 | +0 |
| generated.freezed | 52313 | 55276 | +2963 |
| generated.go_router | 1526 | 1752 | +226 |
| generated.injectable | 3086 | 3489 | +403 |
| generated.json | 1738 | 1812 | +74 |
| generated.l10n | 9614 | 10794 | +1180 |
| generated.other | 0 | 0 | +0 |
| generated.retrofit | 4686 | 4955 | +269 |
| packages | 114 | 124 | +10 |
| packages.app | 10 | 10 | +0 |
| packages.feature | 54 | 64 | +10 |
| packages.utility | 50 | 50 | +0 |
| source.hand | 33652 | 34752 | +1100 |
| source.scaffold | 30290 | 33525 | +3235 |
| test.hand | 64461 | 65180 | +719 |
| test.scaffold | 19363 | 21666 | +2303 |
| tooling | 51405 | 51405 | +0 |

## Test targets

```
//feature/developer/developer_feature_flags:architecture_test            PASSED in 0.2s
//feature/developer/developer_feature_flags:bdd_test                     PASSED in 1.1s
//feature/developer/developer_menu:architecture_test                     PASSED in 0.3s
//feature/developer/developer_menu:bdd_test                              PASSED in 1.0s
//feature/developer/developer_network_inspector:architecture_test        PASSED in 0.2s
//feature/developer/developer_network_inspector:bdd_test                 PASSED in 2.1s
//feature/developer/developer_network_inspector:contract_test            PASSED in 0.3s
//feature/developer/developer_network_inspector:flow_scope_test          PASSED in 1.1s
//feature/profile/profile_achievements:architecture_test                 PASSED in 0.2s
//feature/profile/profile_achievements:bdd_test                          PASSED in 2.4s
//feature/profile/profile_achievements:contract_test                     PASSED in 0.5s
//feature/profile/profile_achievements:flow_scope_test                   PASSED in 1.2s
//feature/profile/profile_avatar_picker:architecture_test                PASSED in 0.2s
//feature/profile/profile_avatar_picker:bdd_test                         PASSED in 1.2s
//feature/profile/profile_avatar_picker:flow_scope_test                  PASSED in 1.1s
//feature/profile/profile_overview:architecture_test                     PASSED in 0.2s
//feature/profile/profile_overview:bdd_test                              PASSED in 1.3s
//feature/settings/settings_accessibility:architecture_test              PASSED in 0.3s
//feature/settings/settings_accessibility:bdd_test                       PASSED in 1.0s
//feature/settings/settings_language:architecture_test                   PASSED in 0.2s
//feature/settings/settings_language:bdd_test                            PASSED in 1.2s
//feature/settings/settings_notifications:architecture_test              PASSED in 0.2s
//feature/settings/settings_notifications:bdd_test                       PASSED in 1.0s
//feature/settings/settings_privacy:architecture_test                    PASSED in 0.2s
//feature/settings/settings_privacy:bdd_test                             PASSED in 0.9s
Executed 25 out of 25 tests: 25 tests pass.
```

**PASS: wave**
