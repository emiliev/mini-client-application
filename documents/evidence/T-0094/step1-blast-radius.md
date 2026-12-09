# Blast radius of every package (`bazel query`, counts only)

500 test targets; 153 packages with a library rule; median package reaches 21 tests.
Share of all tests a change in the package re-runs: {">50%": 25, "<=50%": 12, "<=20%": 10, "<=5%": 94, "<=1%": 12}.

| package | tests | direct | transitive | own | dependent packages | top carriers (tests) |
|---|---|---|---|---|---|---|
| utility/mc_mocked_backend | 343 | 161 | 182 | 1 | 68 | utility/mc_fixtures_identity (258), utility/mc_fixtures_characters (230), utility/mc_test_utils (227) |
| utility/mc_di | 342 | 201 | 141 | 2 | 110 | utility/mc_monitoring (326), utility/mc_storage (325), utility/mc_config (321) |
| utility/mc_media | 332 | 168 | 164 | 3 | 65 | utility/mc_fixtures_identity (258), utility/mc_ds_media (240), utility/mc_fixtures_characters (230) |
| utility/mc_prelude | 331 | 35 | 296 | 1 | 86 | utility/mc_storage (325), utility/mc_api_client (313), utility/mc_session (273) |
| utility/mc_monitoring | 327 | 108 | 219 | 2 | 93 | utility/mc_api_client (313), utility/mc_bloc_kit (276), utility/mc_feature_flow (261) |
| utility/mc_storage | 326 | 80 | 246 | 2 | 23 | utility/mc_session (273), utility/mc_analytics (257), utility/mc_appearance (251) |
| utility/mc_api_errors | 323 | 36 | 287 | 2 | 85 | utility/mc_api_client (313), utility/mc_api_auth (271), utility/mc_appearance (251) |
| utility/mc_config | 321 | 53 | 268 | 2 | 7 | utility/mc_api_client (313), utility/mc_analytics (257), utility/mc_feature_flags (250) |
| utility/mc_api_client | 314 | 71 | 243 | 3 | 81 | utility/mc_api_auth (271), utility/mc_appearance (251), utility/mc_feature_flags (250) |
| utility/mc_ds_tokens | 308 | 56 | 252 | 1 | 41 | utility/mc_ds_theme (307), utility/mc_ds_layout (304), utility/mc_ds_buttons (297) |
| utility/mc_ds_theme | 307 | 250 | 57 | 2 | 109 | utility/mc_ds_buttons (297), utility/mc_ds_feedback (283), utility/mc_ds_navigation (249) |
| utility/mc_ds_layout | 304 | 52 | 252 | 2 | 87 | utility/mc_ds_buttons (297), utility/mc_ds_feedback (283), utility/mc_ds_navigation (249) |
| utility/mc_ds_buttons | 297 | 46 | 251 | 2 | 78 | utility/mc_ds_feedback (283), utility/mc_ds_overlays (157), utility/mc_ds_lists (156) |
| utility/mc_ds_feedback | 283 | 54 | 229 | 2 | 76 | utility/mc_feature_flow (261), utility/mc_ds_lists (156), app/wiring/app_core (44) |
| utility/mc_bloc_kit | 277 | 24 | 253 | 3 | 86 | utility/mc_feature_flow (261), app/wiring/app_core (44), feature/characters/characters_list (23) |
| utility/mc_event_bus | 275 | 98 | 177 | 2 | 28 | utility/mc_session (273), utility/mc_test_utils (227), app/wiring/app_core (44) |
| utility/mc_session | 274 | 96 | 178 | 3 | 46 | utility/mc_api_auth (271), utility/mc_appearance (251), utility/mc_feature_flags (250) |
| utility/mc_api_auth | 272 | 101 | 171 | 5 | 45 | utility/mc_appearance (251), utility/mc_test_utils (227), utility/mc_test_steps (109) |
| utility/mc_l10n_core | 263 | 22 | 241 | 1 | 80 | utility/mc_feature_flow (261), feature/characters/characters_list (23), feature/characters/characters_details (23) |
| utility/mc_feature_flow | 262 | 140 | 122 | 5 | 87 | feature/characters/characters_list (23), feature/characters/characters_details (23), feature/teams/teams_list (22) |
| third_party/flow_builder | 261 | 4 | 257 | 0 | 1 | utility/mc_feature_flow (261) |
| utility/mc_fixtures_identity | 259 | 158 | 101 | 4 | 51 | utility/mc_test_steps (109), utility/mc_fixtures_library (70), utility/mc_fixtures_commerce (69) |
| utility/mc_analytics | 258 | 43 | 215 | 7 | 22 | utility/mc_test_utils (227), utility/mc_test_steps (109), app/wiring/app_core (44) |
| utility/mc_appearance | 252 | 49 | 203 | 6 | 6 | utility/mc_test_utils (227), app/wiring/app_core (44), feature/settings/settings_home (21) |
| utility/mc_feature_flags | 251 | 34 | 217 | 6 | 5 | utility/mc_test_utils (227), app/wiring/app_core (44), feature/trivia/trivia_quiz (21) |
| utility/mc_ds_navigation | 249 | 97 | 152 | 2 | 84 | feature/characters/characters_list (23), feature/characters/characters_details (23), feature/teams/teams_list (22) |
| utility/mc_formatters | 248 | 28 | 220 | 2 | 4 | utility/mc_test_utils (227), app/wiring/app_core (44), feature/comics/comics_details (22) |
| utility/mc_ds_media | 240 | 161 | 79 | 3 | 73 | utility/mc_ds_cards (152), app/wiring/app_core (44), feature/characters/characters_list (23) |
| utility/mc_fixtures_characters | 230 | 73 | 157 | 3 | 22 | utility/mc_fixtures_comics (201), utility/mc_fixtures_editorial (67), utility/mc_fixtures_discovery (52) |
| utility/mc_test_utils | 227 | 223 | 4 | 8 | 103 | utility/mc_test_steps (109), app/mini_client (14), utility/mc_ds_testing (4) |
| utility/mc_fixtures_media | 219 | 207 | 12 | 2 | 86 | app/wiring/app_core (44), app/mini_client (14), utility/mc_fixtures_commerce (6) |
| utility/mc_fixtures_comics | 201 | 116 | 85 | 3 | 35 | utility/mc_fixtures_library (70), utility/mc_fixtures_commerce (69), utility/mc_fixtures_editorial (67) |
| utility/mc_paging | 171 | 9 | 162 | 6 | 43 | utility/mc_ds_lists (156), feature/characters/characters_list (23), feature/teams/teams_list (22) |
| utility/mc_ds_overlays | 157 | 25 | 132 | 2 | 5 | utility/mc_test_steps (109), app/wiring/app_core (44), feature/trivia/trivia_quiz (21) |
| utility/mc_ds_lists | 156 | 6 | 150 | 3 | 40 | feature/characters/characters_list (23), feature/teams/teams_list (22), feature/locations/locations_list (22) |
| utility/mc_ds_cards | 152 | 78 | 74 | 2 | 42 | feature/characters/characters_list (23), feature/characters/characters_details (23), feature/teams/teams_list (22) |
| utility/mc_test_steps | 109 | 109 | 0 | 4 | 87 | feature/library/library_reading_list_editor (3), feature/discovery/discovery_search (3), feature/teams/teams_builder (2) |
| utility/mc_ds_inputs | 83 | 26 | 57 | 2 | 11 | utility/mc_ds_forms (51), feature/library/library_reading_list_editor (22), feature/characters/characters_search (22) |
| utility/mc_fixtures_library | 70 | 39 | 31 | 4 | 9 | app/wiring/app_core (44), feature/library/library_reading_list_editor (5), feature/offline/offline_downloads (3) |
| utility/mc_fixtures_commerce | 69 | 40 | 29 | 6 | 9 | app/wiring/app_core (44), feature/store/store_home (4), feature/store/store_promotions (3) |
| utility/mc_fixtures_editorial | 68 | 37 | 31 | 5 | 8 | app/wiring/app_core (44), feature/trivia/trivia_quiz (5), feature/news/news_feed (3) |
| utility/mc_fixtures_platform | 58 | 27 | 31 | 4 | 4 | app/wiring/app_core (44), utility/mc_feature_flags (5), feature/developer/developer_network_inspector (3) |
| utility/mc_forms | 55 | 9 | 46 | 4 | 8 | utility/mc_ds_forms (51), feature/library/library_reading_list_editor (22), feature/auth/auth_signin (22) |
| utility/mc_fixtures_discovery | 52 | 22 | 30 | 4 | 3 | app/wiring/app_core (44), feature/discovery/discovery_search (4), app/mini_client (1) |
| utility/mc_ds_forms | 51 | 13 | 38 | 2 | 9 | feature/library/library_reading_list_editor (22), feature/auth/auth_signin (22), feature/teams/teams_builder (21) |
| app/wiring/app_core | 44 | 44 | 0 | 13 | 9 | app/wiring/universe_wiring (19), app/wiring/publishing_wiring (17), app/wiring/library_wiring (17) |
| utility/mc_ds_charts | 34 | 10 | 24 | 4 | 3 | feature/characters/characters_details (23), feature/trivia/trivia_quiz (21), app/wiring/app_core (1) |
| feature/characters/characters_details | 25 | 10 | 15 | 5 | 3 | app/wiring/universe_wiring (19), app/sandbox/universe_sandbox (2), tool/l10n_check (1) |
| feature/characters/characters_list | 25 | 10 | 15 | 5 | 3 | app/wiring/universe_wiring (19), app/sandbox/universe_sandbox (2), tool/l10n_check (1) |
| feature/trivia/trivia_quiz | 25 | 10 | 15 | 7 | 2 | app/wiring/chronicle_wiring (17), tool/l10n_check (1) |
| feature/auth/auth_signin | 24 | 9 | 15 | 6 | 2 | app/wiring/account_wiring (17), tool/l10n_check (1) |
| feature/characters/characters_search | 24 | 9 | 15 | 4 | 3 | app/wiring/universe_wiring (19), app/sandbox/universe_sandbox (2), tool/l10n_check (1) |
| feature/comics/comics_details | 24 | 9 | 15 | 6 | 2 | app/wiring/publishing_wiring (17), tool/l10n_check (1) |
| feature/library/library_reading_list_editor | 24 | 9 | 15 | 6 | 2 | app/wiring/library_wiring (17), tool/l10n_check (1) |
| feature/characters/characters_appearances | 23 | 6 | 17 | 4 | 1 | app/wiring/universe_wiring (19) |
| feature/discovery/discovery_search | 23 | 8 | 15 | 5 | 2 | app/wiring/discovery_wiring (17), tool/l10n_check (1) |
| feature/locations/locations_list | 23 | 6 | 17 | 4 | 1 | app/wiring/universe_wiring (19) |
| feature/settings/settings_home | 23 | 8 | 15 | 5 | 2 | app/wiring/account_wiring (17), tool/l10n_check (1) |
| feature/store/store_home | 23 | 8 | 15 | 5 | 2 | app/wiring/commerce_wiring (17), tool/l10n_check (1) |
| feature/teams/teams_list | 23 | 6 | 17 | 4 | 1 | app/wiring/universe_wiring (19) |
| feature/characters/characters_powers | 22 | 5 | 17 | 3 | 1 | app/wiring/universe_wiring (19) |
| feature/characters/characters_timeline | 22 | 5 | 17 | 3 | 1 | app/wiring/universe_wiring (19) |
| feature/locations/locations_details | 22 | 5 | 17 | 3 | 1 | app/wiring/universe_wiring (19) |
| feature/settings/settings_appearance | 22 | 7 | 15 | 4 | 2 | app/wiring/account_wiring (17), tool/l10n_check (1) |
| feature/teams/teams_builder | 22 | 5 | 17 | 3 | 1 | app/wiring/universe_wiring (19) |
| feature/teams/teams_details | 22 | 5 | 17 | 3 | 1 | app/wiring/universe_wiring (19) |
| feature/teams/teams_roster | 22 | 5 | 17 | 3 | 1 | app/wiring/universe_wiring (19) |
| feature/comics/comics_list | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/comics/comics_release_calendar | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/comics/comics_search | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/community/community_comments | 21 | 6 | 15 | 4 | 1 | app/wiring/commerce_wiring (17) |
| feature/community/community_leaderboard | 21 | 6 | 15 | 4 | 1 | app/wiring/commerce_wiring (17) |
| feature/community/community_reviews | 21 | 6 | 15 | 4 | 1 | app/wiring/commerce_wiring (17) |
| feature/creators/creators_bibliography | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/creators/creators_list | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/creators/creators_search | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/developer/developer_network_inspector | 21 | 6 | 15 | 4 | 1 | app/wiring/account_wiring (17) |
| feature/discovery/discovery_recommendations | 21 | 6 | 15 | 4 | 1 | app/wiring/discovery_wiring (17) |
| feature/discovery/discovery_trending | 21 | 6 | 15 | 4 | 1 | app/wiring/discovery_wiring (17) |
| feature/events/events_chronology | 21 | 6 | 15 | 4 | 1 | app/wiring/chronicle_wiring (17) |
| feature/events/events_list | 21 | 6 | 15 | 4 | 1 | app/wiring/chronicle_wiring (17) |
| feature/events/events_search | 21 | 6 | 15 | 4 | 1 | app/wiring/chronicle_wiring (17) |
| feature/help/help_center | 21 | 6 | 15 | 4 | 1 | app/wiring/discovery_wiring (17) |
| feature/help/help_glossary | 21 | 6 | 15 | 4 | 1 | app/wiring/discovery_wiring (17) |
| feature/library/library_collections | 21 | 6 | 15 | 4 | 1 | app/wiring/library_wiring (17) |
| feature/library/library_favourites | 21 | 6 | 15 | 4 | 1 | app/wiring/library_wiring (17) |
| feature/library/library_history | 21 | 6 | 15 | 4 | 1 | app/wiring/library_wiring (17) |
| feature/library/library_reading_lists | 21 | 6 | 15 | 4 | 1 | app/wiring/library_wiring (17) |
| feature/news/news_feed | 21 | 6 | 15 | 4 | 1 | app/wiring/chronicle_wiring (17) |
| feature/notifications/notifications_inbox | 21 | 6 | 15 | 4 | 1 | app/wiring/discovery_wiring (17) |
| feature/offline/offline_downloads | 21 | 6 | 15 | 4 | 1 | app/wiring/library_wiring (17) |
| feature/profile/profile_achievements | 21 | 6 | 15 | 4 | 1 | app/wiring/account_wiring (17) |
| feature/series/series_issues | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/series/series_list | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/series/series_search | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/store/store_catalog | 21 | 6 | 15 | 4 | 1 | app/wiring/commerce_wiring (17) |
| feature/store/store_orders | 21 | 6 | 15 | 4 | 1 | app/wiring/commerce_wiring (17) |
| feature/store/store_promotions | 21 | 6 | 15 | 4 | 1 | app/wiring/commerce_wiring (17) |
| feature/stories/stories_arcs | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/stories/stories_list | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/stories/stories_search | 21 | 6 | 15 | 4 | 1 | app/wiring/publishing_wiring (17) |
| feature/comics/comics_cast | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/comics/comics_credits | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/comics/comics_filter_picker | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/comics/comics_variants | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/community/community_review_compose | 20 | 5 | 15 | 3 | 1 | app/wiring/commerce_wiring (17) |
| feature/creators/creators_details | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/events/events_details | 20 | 5 | 15 | 3 | 1 | app/wiring/chronicle_wiring (17) |
| feature/events/events_participants | 20 | 5 | 15 | 3 | 1 | app/wiring/chronicle_wiring (17) |
| feature/help/help_contact | 20 | 5 | 15 | 3 | 1 | app/wiring/discovery_wiring (17) |
| feature/news/news_article | 20 | 5 | 15 | 3 | 1 | app/wiring/chronicle_wiring (17) |
| feature/notifications/notifications_details | 20 | 5 | 15 | 3 | 1 | app/wiring/discovery_wiring (17) |
| feature/profile/profile_avatar_picker | 20 | 5 | 15 | 3 | 1 | app/wiring/account_wiring (17) |
| feature/series/series_details | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/store/store_checkout | 20 | 5 | 15 | 3 | 1 | app/wiring/commerce_wiring (17) |
| feature/store/store_order_details | 20 | 5 | 15 | 3 | 1 | app/wiring/commerce_wiring (17) |
| feature/store/store_product_details | 20 | 5 | 15 | 3 | 1 | app/wiring/commerce_wiring (17) |
| feature/stories/stories_details | 20 | 5 | 15 | 3 | 1 | app/wiring/publishing_wiring (17) |
| feature/system/system_status | 20 | 5 | 15 | 3 | 1 | app/wiring/discovery_wiring (17) |
| app/wiring/universe_wiring | 19 | 19 | 0 | 2 | 2 | app/mini_client (15), app/sandbox/universe_sandbox (2) |
| feature/developer/developer_feature_flags | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| feature/developer/developer_menu | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| feature/discovery/discovery_explore | 19 | 4 | 15 | 2 | 1 | app/wiring/discovery_wiring (17) |
| feature/discovery/discovery_home | 19 | 4 | 15 | 2 | 1 | app/wiring/discovery_wiring (17) |
| feature/insights/insights_reading_stats | 19 | 4 | 15 | 2 | 1 | app/wiring/library_wiring (17) |
| feature/library/library_collection_stats | 19 | 4 | 15 | 2 | 1 | app/wiring/library_wiring (17) |
| feature/profile/profile_overview | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| feature/series/series_progress | 19 | 4 | 15 | 2 | 1 | app/wiring/publishing_wiring (17) |
| feature/settings/settings_accessibility | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| feature/settings/settings_language | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| feature/settings/settings_notifications | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| feature/settings/settings_privacy | 19 | 4 | 15 | 2 | 1 | app/wiring/account_wiring (17) |
| app/wiring/account_wiring | 17 | 17 | 0 | 2 | 1 | app/mini_client (15) |
| app/wiring/chronicle_wiring | 17 | 17 | 0 | 2 | 1 | app/mini_client (15) |
| app/wiring/commerce_wiring | 17 | 17 | 0 | 2 | 1 | app/mini_client (15) |
| app/wiring/discovery_wiring | 17 | 17 | 0 | 2 | 1 | app/mini_client (15) |
| app/wiring/library_wiring | 17 | 17 | 0 | 2 | 1 | app/mini_client (15) |
| app/wiring/publishing_wiring | 17 | 17 | 0 | 2 | 1 | app/mini_client (15) |
| app/mini_client | 15 | 15 | 0 | 15 | 0 |  |
| utility/mc_fixtures_events | 15 | 15 | 0 | 1 | 6 | feature/events/events_search (3), feature/events/events_list (3), feature/events/events_chronology (3) |
| utility/mc_fixtures_community | 12 | 12 | 0 | 1 | 4 | feature/community/community_reviews (3), feature/community/community_leaderboard (3), feature/community/community_comments (3) |
| utility/mc_ds_testing | 4 | 4 | 0 | 0 | 4 | utility/mc_ds_theme (1), utility/mc_ds_layout (1), utility/mc_ds_feedback (1) |
| app/sandbox/universe_sandbox | 2 | 2 | 0 | 2 | 0 |  |
| tool/l10n_check | 2 | 2 | 0 | 2 | 0 |  |
| spike/api_envelope | 1 | 1 | 0 | 0 | 1 | spike/retrofit_api (1) |
| spike/bdd_sample | 1 | 1 | 0 | 1 | 0 |  |
| spike/di_sample | 1 | 1 | 0 | 1 | 0 |  |
| spike/greeting | 1 | 0 | 1 | 0 | 1 | spike/hello (1) |
| spike/hello | 1 | 1 | 0 | 1 | 0 |  |
| spike/retrofit_api | 1 | 1 | 0 | 1 | 0 |  |
| tool/mc_arch_check | 1 | 1 | 0 | 1 | 0 |  |
| utility/mc_analysis | 1 | 1 | 0 | 1 | 0 |  |
| utility/mc_e2e_utils | 0 | 0 | 0 | 0 | 0 |  |

## Files

| class | files | worst | median | the worst files |
|---|---|---|---|---|
| test utility | 9 | 227 | 227 | `//utility/mc_test_utils:lib/src/test_flags.dart` (227), `//utility/mc_test_utils:lib/src/test_container.dart` (227), `//utility/mc_test_utils:lib/src/session.dart` (227), `//utility/mc_test_utils:lib/src/mocks.dart` (227) |
| test step | 55 | 109 | 109 | `//utility/mc_test_steps:lib/src/storage_io.dart` (109), `//utility/mc_test_steps:lib/src/interaction/i_type_one_character_at_a_time.dart` (109), `//utility/mc_test_steps:lib/src/interaction/i_type.dart` (109), `//utility/mc_test_steps:lib/src/interaction/i_tap_twice_in_quick_succession.dart` (109) |
| fixture data | 179 | 259 | 219 | `//utility/mc_fixtures_identity:lib/src/handlers/tokens.dart` (259), `//utility/mc_fixtures_identity:lib/src/handlers/preferences_handlers.dart` (259), `//utility/mc_fixtures_identity:lib/src/handlers/identity_handlers.dart` (259), `//utility/mc_fixtures_identity:lib/src/generated/generated.dart` (259) |
| barrel | 131 | 343 | 21 | `//utility/mc_mocked_backend:lib/mc_mocked_backend.dart` (343), `//utility/mc_di:lib/mc_di.dart` (342), `//utility/mc_media:lib/mc_media.dart` (332), `//utility/mc_prelude:lib/mc_prelude.dart` (331) |
| pubspec.yaml | 145 | 308 | 21 | `//utility/mc_ds_tokens:pubspec.yaml` (308), `//utility/mc_ds_theme:pubspec.yaml` (307), `//utility/mc_ds_layout:pubspec.yaml` (304), `//utility/mc_ds_buttons:pubspec.yaml` (297) |
| BUILD file | 0 | 0 | 0 |  |
| wiring | 194 | 44 | 17 | `//app/wiring/app_core:lib/testing.dart` (44), `//app/wiring/app_core:lib/src/testing/sign_in_stand_in.dart` (44), `//app/wiring/app_core:lib/src/sign_in/sign_in_request.dart` (44), `//app/wiring/app_core:lib/src/shell/route_probe.dart` (44) |
| app test | 19 | 15 | 1 | `//app/mini_client:test/feature/app_screens.feature` (15), `//app/mini_client:test/trivia_route_test.dart` (1), `//app/mini_client:test/store_route_test.dart` (1), `//app/mini_client:test/sign_in_guard_app_test.dart` (1) |

Tests that list another package's files directly, by package: utility/mc_fixtures_editorial (1)
