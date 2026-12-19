# Task Board

_Owned by Tech Lead. Last updated 2026-11-24._ Status values and lifecycle: [fleet/protocol.md](../fleet/protocol.md#task-lifecycle). Merge gate: [ADR-0006](../adr/0006-verification-strategy.md). The delivery roadmap (Phases A to H, with P-task IDs) is in [plan/README.md §5](../plan/README.md#5-delivery-roadmap). P-tasks become `T-` tasks here when they are dispatched.

## Active and recent
| ID | Title | Status | Owner | Depends on | Branch |
|---|---|---|---|---|---|
| [T-0099](T-0099-speed-up-bazel-analyze.md) | Speed up the Bazel analyze command (umbrella; PO 2026-12-14) | In Progress: three tracks dispatched 2026-12-14 | Tech Lead | T-0097 | per track |
| [T-0100](T-0100-analyze-speed-rules-side.md) | Analyze speed, the rules side: upstream `main` as a preview, its opt-in flags, the worker tool | In Progress | Engineer (Opus) / ADR-0015 | T-0097 | `fleet/T-0100-analyze-speed-rules` |
| [T-0101](T-0101-analyze-speed-project-graph.md) | Analyze speed, the project side: the fan-out map, unused dependencies, core splits, the rule set | In Progress | Engineer (Opus) / ADR-0015 | T-0097 | `fleet/T-0101-analyze-speed-project` |
| [T-0102](T-0102-analyze-speed-command-and-bazel.md) | Analyze speed, the command and Bazel: the end-to-end breakdown, worker counts, settings, other designs | In Progress | Engineer (Opus) / ADR-0015 | T-0097, T-0081 | `fleet/T-0102-analyze-speed-command` |
| [T-0098](T-0098-rules-bump-and-second-profiling-round.md) | Bump the rules to the next upstream release; second profiling round (tests and analyzer) | In Progress: **Part 1 merged 2026-12-19** (`f257729a`; `rules_dart` and `rules_flutter` 1.1.0, empty patch queue); the TL's timed round (clean, null, full cache hit, incremental) is next | Engineer (Opus) + TL timed windows / ADR-0015 | the upstream release | `fleet/T-0098-rules-bump` (not created) |
| [T-0097](T-0097-analyzer-profiling.md) | Profile the Bazel analyzer against the stock analyzer (time, memory, parity) | Done 2026-12-13: steps 1 and 2 (`2f7058d9`) and step 3 (`99a71ee1`: backports of upstream #242, #291, #295; window 7); F-0100; upstream #237, #238, #283, #330, all fixed on upstream `main` | Engineer (Opus) + TL timed windows / ADR-0015 | T-0093, T-0094 | `fleet/T-0097-analyzer-profiling` |
| [T-0096](T-0096-flaky-storage-tests.md) | Root-cause the three tests that fail rarely under load (storage I/O in tests) | Done 2026-12-12 (`a06d4b79`; 0 failures in the loaded re-check of 36 targets; F-0098) | Engineer (Opus) / ADR-0015 + flake check | — | `fleet/T-0096-flaky-storage-tests` |
| [T-0095](T-0095-rules-test-perf-patches.md) | Rules-side test performance: patches and upstream reports | Done 2026-12-10: patch 1 merged (Verifier PASS on `7e2f7317`) and timed (F-0097); U-0004 to U-0012 filed as issues #190 to #198 | Engineer (Opus) / ADR-0015 + Verifier per patch + timed A/B | T-0093, T-0094 step 1 | `fleet/T-0095-rules-test-perf-patches` |
| [T-0094](T-0094-test-speed.md) | `bazel test` as fast as it can be: kernel use and blast radius | **In Progress** | Engineer (Opus) / ADR-0015; TL timed windows | T-0093 for the timed runs | `fleet/T-0094-test-speed` |
| [T-0093](T-0093-rules-bump-latest.md) | Update the rules to the latest releases (`rules_dart-v0.44.0`, `rules_flutter-v0.49.0`) | Done (`b2dd012e`; Verifier PASS on `49533ac1`; branch CI run 48343463743 green on the merge result, 14 gates) | Engineer (Opus) / ADR-0015 + Verifier + CI | T-0091 | `fleet/T-0093-rules-bump-latest` |
| [T-0092](T-0092-ci-green-again.md) | CI green again: gate 6 must not need the code generators (URGENT) | Done (`d88ec38e`; CI run 47276815261 green) | Engineer (Sonnet) / ADR-0015 + a green CI run | — | `fleet/T-0092-ci-green-again` |
| [T-0091](T-0091-rules-migration.md) | Move the rules pins to the latest releases (plan 06 M2, M3) | Done (`f35ec4eb`; `rules_dart-v0.38.0`, `rules_flutter-v0.42.0`; Verifier PASS; CI green) | Engineer (Opus) / ADR-0015 + Verifier + CI | T-0090, T-0087 wave 5 | `fleet/T-0091-rules-migration` |
| [T-0090](T-0090-rules-fork-new-layout.md) | `tool/rules_fork.sh` for the monorepo layout and `archive_override` (plan 06 M1) | Done (`8042cf16`) | Engineer (Opus) / ADR-0015 | T-0088 | `fleet/T-0090-rules-fork-new-layout` |
| [T-0089](T-0089-profiling-campaign-2.md) | Profiling campaign 2: build time and memory without Bazel codegen, app memory at run time, a dev session | Closed 2026-12-09: harness merged; one timed window (F-0089); redirected to T-0094 | TL windows + Engineer (Opus) / ADR-0015 | T-0086 | `fleet/T-0089-profiling-campaign-2` |
| [T-0088](T-0088-rules-migration-plan.md) | Plan the migration to the new `ai_rules_dart` / `ai_rules_flutter` versions (plan and spike only) | Done (`df0acacb`; plan 06, ADR-0020 Proposed) | Engineer (Opus) / TL review | — | `fleet/T-0088-rules-migration-plan` |
| [T-0087](T-0087-mass-package-generation.md) | Mass-generate packages: catalogue, `mcgen spec synth`, first waves | Done (`19eec4f3`): waves 1 to 5, 73 generated modules; 144 packages, 84 features, 500 tests. Generation stopped by the PO | Engineer (Opus) / ADR-0015 | T-0086 for the waves | `fleet/T-0087-mass-package-generation` |
| [T-0086](T-0086-committed-generated-code.md) | Commit generated code; no code generator in the Bazel build (ADR-0019) | Done (`429ee4f0`; Verifier FAIL on one defect, fixed) | Engineer (Opus) / ADR-0015 + Verifier | T-0084 | `fleet/T-0086-committed-generated-code` |
| [T-0085](T-0085-codegen-worker-memory.md) | Optimise: codegen and kernel worker memory (H2, H8, H9; U-0002) | **Superseded** by ADR-0019 (parked; the kernel-worker part moves to campaign 2) | Engineer (Sonnet) / ADR-0015 | T-0082 | `fleet/T-0085-codegen-worker-memory` |
| [T-0084](T-0084-symlink-staging.md) | Optimise: per-file symlink staging (H3; U-0003) | Done (`3d557e57`; Verifier PASS; timed A/B in campaign 2) | Engineer (Opus) / ADR-0015 + Verifier (rules patch) | T-0082 | `fleet/T-0084-symlink-staging` |
| [T-0083](T-0083-codegen-inputs.md) | Optimise: codegen re-runs only when its real inputs change (H1, H5; U-0001) | Closed: superseded by ADR-0019; wrap-up merged (`425c9c68`) | Engineer (Opus) / ADR-0015 + Verifier (rules patch) | T-0082 | `fleet/T-0083-codegen-inputs` |
| [T-0082](T-0082-bazel-profiling-baseline.md) | Bazel profiling, campaign 1: baseline of the current tree | **Partial**: merged `2fa2517c`; timed clean cells pending AC power | Engineer (Opus) / ADR-0015 | T-0016 | `fleet/T-0082-bazel-profiling-baseline` |
| [T-0081](T-0081-ci-warm-speed.md) | CI: profile a warm run and cut its fixed overhead (P-123) | **Step A merged 2026-12-10** (`c2a39d33`: affected mode for gates 2, 3, 10, 11; the disk-cache cap; the free-space preflight); the GitHub probe runs and the profiling scope are open | Engineer (Sonnet) / ADR-0015 + CI runs | T-0068, T-0094 | `fleet/T-0081-ci-affected-tests` |
| [T-0080](T-0080-mcgen-analyze-on-gen.md) | `mcgen gen` analyses what it generates (P-129) | Done (`e7c74188`) | Engineer (Sonnet) / ADR-0015 | T-0077 | `fleet/T-0080-mcgen-analyze-on-gen` |
| [T-0077](T-0077-mcgen-settings.md) | `mcgen` ST archetype: `settings_appearance` and `settings_home` round-trip | merged `025daa39` |
| [T-0078](T-0078-mcgen-interactive.md) | `mcgen` IX archetype: `trivia_quiz` round-trip + 2 probes | Done (`fe640ffb`) | Engineer (Sonnet) / ADR-0015 | T-0074 | `fleet/T-0078-mcgen-interactive` |
| [T-0079](T-0079-mcgen-route-specs.md) | `mcgen wire` owns the hand-written groups (route specs); FW/DB routing (P-128 a, e) | Done (`97457ebf`) | Engineer (Opus) / ADR-0015 | T-0074, T-0075, T-0076 | `fleet/T-0079-mcgen-route-specs` |
| [T-0075](T-0075-mcgen-form-wizard.md) | `mcgen` FW archetype: `library_reading_list_editor` and `auth_signin` round-trip | merged `071062c4` |
| [T-0076](T-0076-mcgen-dashboard.md) | `mcgen` DB archetype: `store_home` round-trip, plus 2 probes | merged `99d40574` |
| [T-0074](T-0074-mcgen-wire-buildgen.md) | `mcgen wire` + `buildgen`, `/catalogue` (P2-08); ADR-0018 | merged `f7230291` |
| [T-0072](T-0072-mcgen-section-detail.md) | `mcgen` SC archetype: `comics_details` and `characters_details` round-trip | merged `48dd4443` |
| [T-0073](T-0073-mcgen-search.md) | `mcgen` SR archetype: `discovery_search` and `characters_search` round-trip | merged `96793201` |
| [T-0069](T-0069-mcgen-list-detail.md) | `mcgen` list-detail archetype; `characters_list` round-trips byte for byte (P2-04); ADR-0017 | merged `6d34c618` |
| [T-0071](T-0071-characters-search.md) | `characters_search` (F003): prefix search, sort and team facets, history | merged `8e45bf30` |
| [T-0070](T-0070-settings-home.md) | `settings_home` (F055) with the `/settings` parent route | merged `d235ffee` |
| [T-0068](T-0068-ci-github-actions.md) | CI: GitHub Actions (macOS, Bazel caches) runs the merge gates on `main`, `fleet/**`, PRs and on demand | merged `fe063d24` |
| [T-0066](T-0066-auth-sign-in.md) | `auth_signin` (F045) and the `/me/**` sign-in guard; fixture sheet removed | merged `4607381c` |
| [T-0067](T-0067-characters-details.md) | `characters_details` (F002): the profile behind "See full profile" | merged `21b57873` |
| [T-0065](T-0065-mcgen-core.md) | `tool/mcgen` core (P2-01); ADR-0016 | merged `a6da9bde` |
| [T-0063](T-0063-settings-appearance-exemplar.md) | `settings_appearance`, the ST exemplar (P1-22); `mc_appearance`; ADR-0013 | merged `9b85870` |
| [T-0064](T-0064-trivia-quiz-exemplar.md) | `trivia_quiz`, the IX exemplar (P1-23); ADR-0014 | merged `09171cc` |
| [T-0062](T-0062-tooling-hygiene.md) | Tooling hygiene: format gate, e2e bundle id and roles, sheet handle pin | merged `acfe0c5` |
| [T-0056](T-0056-store-home-exemplar.md) | `store_home`, the DB exemplar (P1-21); ADR-0012 | merged `ee4317f` |
| [T-0061](T-0061-fixtures-identity-preferences.md) | Identity preferences routes (GET/PATCH, `ifVersion`) for ST | merged `a16a332` |
| [T-0060](T-0060-fixtures-editorial-trivia.md) | `mc_fixtures_editorial` trivia: seeded rounds, server-side scoring | merged `a6e5df7` |
| [T-0058](T-0058-ds-overlays.md) | `mc_ds_overlays`; sign-in sheet on `McSheet` | merged `f0f1539` |
| [T-0059](T-0059-ds-charts.md) | `mc_ds_charts`: bar, line, donut, radar, timeline | merged `6ae4a7f` |
| [T-0057](T-0057-appflows-async-guard-pins.md) | Pin the `AppFlows` async-guard paths (P-110) | merged `95396a7` |
| [T-0055](T-0055-e2e-false-pass.md) | `tool/e2e_ios.sh` false PASS fixed; e2e re-baselined 11/11 | merged `5e33a15` |
| [T-0054](T-0054-flow-results-hardening.md) | `AppFlows` hardening: per-call page keys, safe extras, results under overlays, not-found way home | merged `5c9053a` |
| [T-0052](T-0052-feature-flags.md) | `mc_feature_flags` + flags slice of `mc_fixtures_platform` | merged `1b00a7e` |
| [T-0053](T-0053-analytics.md) | `mc_analytics`: typed events, consent gate, app sessions, screen observer, BDD steps | merged `113e895` |
| [T-0050](T-0050-auth-first-send-pin.md) | `mc_api_auth` first-send epoch pin; favourite and reading-list writes pinned | merged `17d0caa` |
| [T-0049](T-0049-deep-link-back-stack.md) | Cold deep links get a back stack; flow-result futures always complete | merged `d6ef20d` |
| [T-0051](T-0051-fixtures-commerce.md) | `mc_fixtures_commerce`: store sections, cart in cents, promotions | merged `7b6a1f4` |











## Done
| ID | Title | Result |
|---|---|---|
| [T-0001](T-0001-documentation-scaffold.md) | Documentation scaffold & fleet protocol | merged |
| [T-0006](T-0006-link-github-remote.md) | Link GitHub remote | merged |
| [T-0008](T-0008-marvel-api-research.md) | Marvel API status research | F-0003 |
| [T-0009](T-0009-verification-pipeline-spike.md) | Verification pipeline spike (iOS) | PASS, F-0004 |
| [T-0046](T-0046-discovery-search-exemplar.md) | **`discovery_search`, the SR exemplar** (P1-19): debounced search, grouped results, history, `discovery_wiring`, `DebouncedQuery.submit` | merged; Verifier [PASS](../evidence/T-0046/verification-report.md) (Opus, then a narrow Sonnet merge re-check); F-0046 |
| [T-0048](T-0048-reading-list-editor-exemplar.md) | **`library_reading_list_editor`, the FW exemplar** (P1-20): 3-step wizard, **flow-result pattern** (`FlowResultRoute` + `AppFlows`), server field errors via `reject()` | merged; Verifier [PASS](../evidence/T-0048/verification-report.md) (Opus, single pass); F-0048 |
| [T-0047](T-0047-fixtures-library.md) | `mc_fixtures_library`: per-user reading lists with CRUD, typed validation, 404 for foreign lists, bearer via identity | merged; Verifier [PASS](../evidence/T-0047/verification-report.md) (Sonnet, single pass) |
| [T-0045](T-0045-forms-kit.md) | `mc_forms` + `mc_ds_forms`: typed validators, form and wizard controllers, a blocked Next that reveals errors, form scaffold | merged; Verifier [PASS](../evidence/T-0045/verification-report.md) (Sonnet, single pass); F-0045 |
| [T-0044](T-0044-ds-inputs.md) | `mc_ds_inputs`: text and search fields, chips, segmented control, stepper (intrinsic-safe) | merged; Verifier [PASS](../evidence/T-0044/verification-report.md) (Sonnet, single pass); F-0043 |
| [T-0043](T-0043-fixtures-discovery.md) | `mc_fixtures_discovery`: global search (characters and comics), deterministic tiers, diacritic folding, suggestions | merged; Verifier [PASS](../evidence/T-0043/verification-report.md) (Sonnet, single pass) |
| [T-0041](T-0041-comics-details-exemplar.md) | **`comics_details`, the SC exemplar** (P1-18): sections, auth-gated favourite, `publishing_wiring`, comics deep link | merged; Verifier [PASS](../evidence/T-0041/verification-report.md) (re-verified after FAIL); F-0040 |
| [T-0042](T-0042-ide-sync.md) | **`tool/ide_sync`**: Bazel-generated code in the checkout, so the IDE, `flutter run`, debugging and hot reload work (P3-10) | merged; Verifier [PASS](../evidence/T-0042/verification-report.md) (Sonnet, re-verified); F-0041 |
| [T-0039](T-0039-session-and-auth.md) | Auth slice: `mc_session` (epoch), `mc_api_auth` (bearer, single refresh, no cross-account replay), `mc_fixtures_identity` (sign-in, favourites) | merged; Verifier [PASS](../evidence/T-0039/verification-report.md) (re-verified after FAIL); F-0038 |
| [T-0040](T-0040-ds-navigation.md) | `mc_ds_navigation`: `McAppBar` (large title, `bottom`), `McTabBar`, `McSectionHeader`; `characters_list` on `McAppBar` | merged; Verifier [PASS](../evidence/T-0040/verification-report.md) (re-verified, Sonnet narrow); F-0039 |
| [T-0038](T-0038-fixtures-comics.md) | `mc_fixtures_comics`: 2,400 comics, series, creators, variants (P1-08 subset) | merged; Verifier [PASS](../evidence/T-0038/verification-report.md) (re-verified after review fixes) |
| [T-0037](T-0037-flow-back-button-hardening.md) | `McFlowBackButton` hardened: outer-route changes, safe outside flows, local-history/drawer precedence, nested navigators, flow_builder patch change 5 | merged; Verifier [PASS](../evidence/T-0037/verification-report.md) (re-verified after review fixes); F-0036 |
| [T-0036](T-0036-flow-back-button.md) | `McFlowBackButton` + flow_builder stale-`PopScope` fix (P-074, P-076) | merged; Verifier [PASS](../evidence/T-0036/verification-report.md) (re-verified after FAIL); F-0035 |
| [T-0033](T-0033-universe-wiring-and-sandbox.md) | **`characters_list` in the app**: `universe_wiring`, `universe_sandbox`, home entry, deep links, simulator e2e | merged; Verifier [PASS](../evidence/T-0033/verification-report.md) (3 rounds; R1 fixed via T-0035); F-0032 |
| [T-0035](T-0035-flow-builder-deep-link-hijack.md) | Deep links survive a mounted `FeatureFlow`: flow_builder 0.1.0 vendored with a 3-hunk patch | merged; Verifier [PASS](../evidence/T-0035/verification-report.md) (re-verified after review fixes); F-0034 |
| [T-0034](T-0034-exemplar-workarounds-removal.md) | Exemplar matches plan 01: flow `provide:`/delegates/non-listening `di`/back button/test hook, `$PagedStateCopyWith`, release-safe base URL, card height | merged; Verifier [PASS](../evidence/T-0034/verification-report.md) (re-verified after review fixes); F-0033 |
| [T-0032](T-0032-characters-list-exemplar.md) | **`characters_list`, the first Marvel feature** (LD exemplar, P1-17 feature package) | merged; Verifier [PASS](../evidence/T-0032/verification-report.md) (re-verified after FAIL); F-0031 |
| [T-0031](T-0031-ds-lists-media-cards.md) | DS `mc_ds_media`, `mc_ds_lists`, `mc_ds_cards` (P1-12 subset): paged grid and list, `McImage`, `McMediaCard`, 80 goldens | merged; Verifier [PASS](../evidence/T-0031/verification-report.md) (re-verified after FAIL); F-0030 |
| [T-0030](T-0030-paging-and-media-kits.md) | `mc_paging` + `mc_media` kits (P1-14 subset, U14, U19) | merged; Verifier [PASS](../evidence/T-0030/verification-report.md) (re-verified after review fixes); F-0029 |
| [T-0029](T-0029-bdd-generator.md) | BDD generator (`.feature` → tests), `mc_bdd_tests`, `mc_test_steps` skeleton, patch 0003 (P3-05) | merged; Verifier [PASS](../evidence/T-0029/verification-report.md) (re-verified after FAIL); F-0027 |
| [T-0028](T-0028-injectable-shim.md) | injectable two-stage shim, vendored generator without lean_builder, patch 0002 (P3-04) | merged; Verifier [PASS](../evidence/T-0028/verification-report.md) (re-verified after review fixes); F-0028 |
| [T-0027](T-0027-retrofit-shim.md) | retrofit codegen shim, patch 0001 (P3-03): byte-identical to build_runner | merged; Verifier [PASS](../evidence/T-0027/verification-report.md) (re-verified after FAIL); F-0025, F-0026 |
| [T-0026](T-0026-test-utils-harness.md) | `mc_test_utils` harness: Tide's `test_utils` (P5-01) | merged; Verifier [PASS](../evidence/T-0026/verification-report.md); F-0024 |
| [T-0024](T-0024-rules-patch-queue.md) | Rules patch queue: `tool/rules_fork.sh` (P3-02) | merged; Verifier [PASS](../evidence/T-0024/verification-report.md) (3 rounds); F-0022 |
| [T-0025](T-0025-l10n-core.md) | `mc_l10n_core`, `mc_formatters`, `l10n_check` + workspace gate (P1-13) | merged; Verifier [PASS](../evidence/T-0025/verification-report.md); F-0023 |
| [T-0021](T-0021-app-shell.md) | **App shell on the iOS simulator**: `app_core`, `app/mini_client`, 7 wirings (P1-16) | merged; Verifier [PASS](../evidence/T-0021/verification-report.md); F-0020, F-0021 |
| [T-0022](T-0022-feature-flow-and-bloc-kit.md) | `mc_bloc_kit` + `mc_feature_flow` (P1-04, flow_builder spike) | merged; Verifier [PASS](../evidence/T-0022/verification-report.md) (3 rounds); F-0018 |
| [T-0023](T-0023-api-client-and-errors.md) | `mc_api_errors` + `mc_api_client` (P1-05 subset) | merged; Verifier [PASS](../evidence/T-0023/verification-report.md); F-0017, F-0019 |
| [T-0020](T-0020-config-monitoring-eventbus-storage.md) | `mc_config`, `mc_monitoring`, `mc_event_bus`, `mc_storage` (P1-03) | merged; Verifier [PASS](../evidence/T-0020/verification-report.md); F-0016 |
| [T-0018](T-0018-mocked-backend-and-character-fixtures.md) | `mc_mocked_backend` + character and media fixtures (P1-06, P1-07) | merged; Verifier [PASS](../evidence/T-0018/verification-report.md); F-0015 |
| [T-0019](T-0019-design-system-foundation.md) | Design-system foundation `mc_ds_*` (P1-11) | merged; Verifier [PASS](../evidence/T-0019/verification-report.md); F-0014 |
| [T-0017](T-0017-workspace-and-foundation.md) | Workspace, `mc_arch_check`, `mc_analysis`, `mc_prelude`, `mc_di` (P1-01, P1-02) | merged; Verifier [PASS](../evidence/T-0017/verification-report.md); F-0013 |
| [T-0014](T-0014-toolchain-bring-up.md) | Toolchain bring-up: Bazel 9.3.0, Flutter 3.47.7, first Flutter iOS app (P3-01) | merged; Verifier [PASS](../evidence/T-0014/verification-report.md); F-0006, F-0007, F-0009 to F-0012 |
| [T-0016](T-0016-perf-harness.md) | Perf harness, ingestion, macOS sampler (P4-01 to P4-03) | merged; Verifier [PASS](../evidence/T-0016/verification-report.md); F-0008 |
| [T-0015](T-0015-tool-loc.md) | `tool/loc` LOC counter (P2-02) | merged; Verifier [PASS](../evidence/T-0015/verification-report.md) |
| [T-0013](T-0013-enterprise-plan.md) | Enterprise plan (Tide × Bazel stress test) | verified; 49 audit findings resolved |
| [T-0012](T-0012-ios-sim-e2e-runner.md) | iOS simulator e2e runner (`tool/e2e_ios.sh`) | merged; Verifier [PASS](../evidence/T-0012/verification-report.md); F-0005 |

## Superseded by the enterprise plan (2026-11-23)
| ID | Title | Replaced by |
|---|---|---|
| [T-0002](T-0002-product-charter.md) | Product charter & MVP scope | Plan README §1, §3 and the plan 01 catalogue (Q-008 superseded) |
| [T-0003](T-0003-flutter-project-scaffold.md) | Flutter project scaffold | P1-01 + P3-01 |
| [T-0004](T-0004-architecture-decision.md) | Architecture & tech-stack decisions | Plan + ADR-0007 to ADR-0010 |
| [T-0005](T-0005-ci-quality-gates.md) | `tool/verify.sh` & CI | P5-09 + P4-19 |
| [T-0007](T-0007-mocked-backend-module.md) | `mocked_backend` module | P1-06 to P1-10 |
| [T-0010](T-0010-e2e-visual-harness.md) | E2E & visual harness | P5-10 |
| [T-0011](T-0011-mvp-journey-e2e.md) | Full MVP journey e2e | P5-12 |

## Next up (Phase A waves A2 to A4)
P3-01 toolchain + Dart version · P3-02 patch queue · P3-03 retrofit shim · P3-04 injectable two-stage · P3-05 BDD generator · P3-07 go_router + l10n + app shell · P1-04 flow_builder on 3.47.7 · P1-01 workspace skeleton · P2-02 `tool/loc` · P4-01 to P4-03 perf harness and sampler.

```mermaid
flowchart LR
    T13[T-0013 plan] --> A[Phase A spikes]
    T12[T-0012 sim runner] --> A
    A --> B[Phase B foundation] --> C[Phase C S0 exemplars] --> D[Phase D mcgen] --> E[Phase E S1→S2] --> G[Phase G S3 + S4]
    C -.-> F[Phase F optimise & upstream] -.-> G --> H[Phase H journeys & report]
```
