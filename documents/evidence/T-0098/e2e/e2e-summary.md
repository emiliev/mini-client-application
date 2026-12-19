# E2E summary: T-0098 (engineer)

| Field | Value |
|---|---|
| Result | **PASS** |
| Task | T-0098 |
| Role | engineer |
| Project | `/tmp/mc-T-0098-engineer-proj/app/mini_client` |
| Device | iPhone 17 Pro (`com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro`) |
| Runtime | iOS 26.2 (`com.apple.CoreSimulator.SimRuntime.iOS-26-2`) |
| Simulator | `mc-T-0098-engineer-85999` |
| Simulator UDID | `4D6C5DFD-352A-4182-9AC8-51ED460E746A` |
| Runner | `fvm flutter drive --driver={driver} --target={target} -d {udid}` |
| Started | 2026-12-19T10:08:20Z |
| Finished | 2026-12-19T10:28:49Z |

## Targets

| Target | Result | Duration | Log |
|---|---|---|---|
| `integration_test/analytics_screens_test.dart` | PASS | 454 s | [e2e-analytics_screens_test.log](e2e-analytics_screens_test.log) |
| `integration_test/auth_signin_journey_test.dart` | PASS | 34 s | [e2e-auth_signin_journey_test.log](e2e-auth_signin_journey_test.log) |
| `integration_test/character_details_deeplink_test.dart` | PASS | 26 s | [e2e-character_details_deeplink_test.log](e2e-character_details_deeplink_test.log) |
| `integration_test/characters_deeplink_test.dart` | PASS | 25 s | [e2e-characters_deeplink_test.log](e2e-characters_deeplink_test.log) |
| `integration_test/characters_journey_test.dart` | PASS | 39 s | [e2e-characters_journey_test.log](e2e-characters_journey_test.log) |
| `integration_test/characters_link_after_flow_test.dart` | PASS | 22 s | [e2e-characters_link_after_flow_test.log](e2e-characters_link_after_flow_test.log) |
| `integration_test/characters_search_deeplink_test.dart` | PASS | 30 s | [e2e-characters_search_deeplink_test.log](e2e-characters_search_deeplink_test.log) |
| `integration_test/characters_search_journey_test.dart` | PASS | 38 s | [e2e-characters_search_journey_test.log](e2e-characters_search_journey_test.log) |
| `integration_test/comic_deeplink_test.dart` | PASS | 31 s | [e2e-comic_deeplink_test.log](e2e-comic_deeplink_test.log) |
| `integration_test/comics_journey_test.dart` | PASS | 40 s | [e2e-comics_journey_test.log](e2e-comics_journey_test.log) |
| `integration_test/not_found_cold_bad_comic_test.dart` | PASS | 21 s | [e2e-not_found_cold_bad_comic_test.log](e2e-not_found_cold_bad_comic_test.log) |
| `integration_test/not_found_cold_test.dart` | PASS | 24 s | [e2e-not_found_cold_test.log](e2e-not_found_cold_test.log) |
| `integration_test/reading_list_deeplink_test.dart` | PASS | 28 s | [e2e-reading_list_deeplink_test.log](e2e-reading_list_deeplink_test.log) |
| `integration_test/reading_list_journey_test.dart` | PASS | 39 s | [e2e-reading_list_journey_test.log](e2e-reading_list_journey_test.log) |
| `integration_test/search_deeplink_test.dart` | PASS | 30 s | [e2e-search_deeplink_test.log](e2e-search_deeplink_test.log) |
| `integration_test/search_journey_test.dart` | PASS | 37 s | [e2e-search_journey_test.log](e2e-search_journey_test.log) |
| `integration_test/settings_deeplink_test.dart` | PASS | 25 s | [e2e-settings_deeplink_test.log](e2e-settings_deeplink_test.log) |
| `integration_test/settings_journey_test.dart` | PASS | 35 s | [e2e-settings_journey_test.log](e2e-settings_journey_test.log) |
| `integration_test/settings_signed_in_test.dart` | PASS | 30 s | [e2e-settings_signed_in_test.log](e2e-settings_signed_in_test.log) |
| `integration_test/store_category_deeplink_test.dart` | PASS | 29 s | [e2e-store_category_deeplink_test.log](e2e-store_category_deeplink_test.log) |
| `integration_test/store_deeplink_test.dart` | PASS | 26 s | [e2e-store_deeplink_test.log](e2e-store_deeplink_test.log) |
| `integration_test/store_journey_test.dart` | PASS | 42 s | [e2e-store_journey_test.log](e2e-store_journey_test.log) |
| `integration_test/trivia_deeplink_test.dart` | PASS | 43 s | [e2e-trivia_deeplink_test.log](e2e-trivia_deeplink_test.log) |
| `integration_test/trivia_journey_test.dart` | PASS | 54 s | [e2e-trivia_journey_test.log](e2e-trivia_journey_test.log) |

## Screenshots

| File | Target | Note |
|---|---|---|
| [01_home.png](01_home.png) | `integration_test/analytics_screens_test.dart` | downscaled from 1206x2622 |
| [02_characters_list.png](02_characters_list.png) | `integration_test/analytics_screens_test.dart` | downscaled from 1206x2622 |
| [03_back_to_home.png](03_back_to_home.png) | `integration_test/analytics_screens_test.dart` | downscaled from 1206x2622 |
| [70_home_signed_out.png](70_home_signed_out.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [71_sign_in_form.png](71_sign_in_form.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [72_home_signed_in.png](72_home_signed_in.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [73_favourite_saved.png](73_favourite_saved.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [74_home_signed_out_again.png](74_home_signed_out_again.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [75_cold_link_sign_in.png](75_cold_link_sign_in.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [76_editor_after_sign_in.png](76_editor_after_sign_in.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [77_back_to_home.png](77_back_to_home.png) | `integration_test/auth_signin_journey_test.dart` | downscaled from 1206x2622 |
| [55_deep_link_character_details.png](55_deep_link_character_details.png) | `integration_test/character_details_deeplink_test.dart` | downscaled from 1206x2622 |
| [55b_back_from_details_is_list.png](55b_back_from_details_is_list.png) | `integration_test/character_details_deeplink_test.dart` | downscaled from 1206x2622 |
| [55c_back_from_list_is_home.png](55c_back_from_list_is_home.png) | `integration_test/character_details_deeplink_test.dart` | downscaled from 1206x2622 |
| [05_deep_link_characters.png](05_deep_link_characters.png) | `integration_test/characters_deeplink_test.dart` | downscaled from 1206x2622 |
| [05b_back_from_characters_is_home.png](05b_back_from_characters_is_home.png) | `integration_test/characters_deeplink_test.dart` | downscaled from 1206x2622 |
| [characters_journey_test-01_home.png](characters_journey_test-01_home.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [characters_journey_test-02_characters_list.png](characters_journey_test-02_characters_list.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [03_preview.png](03_preview.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [04_profile_top.png](04_profile_top.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [05_profile_comics.png](05_profile_comics.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [06_comic_page.png](06_comic_page.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [07_back_to_profile.png](07_back_to_profile.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [08_back_to_preview.png](08_back_to_preview.png) | `integration_test/characters_journey_test.dart` | downscaled from 1206x2622 |
| [06_link_after_flow.png](06_link_after_flow.png) | `integration_test/characters_link_after_flow_test.dart` | downscaled from 1206x2622 |
| [97_deep_link_characters_search.png](97_deep_link_characters_search.png) | `integration_test/characters_search_deeplink_test.dart` | downscaled from 1206x2622 |
| [98_back_from_search_is_list.png](98_back_from_search_is_list.png) | `integration_test/characters_search_deeplink_test.dart` | downscaled from 1206x2622 |
| [99_link_to_running_app_characters_search.png](99_link_to_running_app_characters_search.png) | `integration_test/characters_search_deeplink_test.dart` | downscaled from 1206x2622 |
| [90_characters_list_with_search_action.png](90_characters_list_with_search_action.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [91_search_opened.png](91_search_opened.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [92_search_results_name_order.png](92_search_results_name_order.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [93_search_results_sorted_z_to_a.png](93_search_results_sorted_z_to_a.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [94_profile_from_search.png](94_profile_from_search.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [95_back_to_search.png](95_back_to_search.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [96_back_to_list.png](96_back_to_list.png) | `integration_test/characters_search_journey_test.dart` | downscaled from 1206x2622 |
| [18_deep_link_comic.png](18_deep_link_comic.png) | `integration_test/comic_deeplink_test.dart` | downscaled from 1206x2622 |
| [18b_back_from_comic_is_home.png](18b_back_from_comic_is_home.png) | `integration_test/comic_deeplink_test.dart` | downscaled from 1206x2622 |
| [19_link_to_running_app_comic.png](19_link_to_running_app_comic.png) | `integration_test/comic_deeplink_test.dart` | downscaled from 1206x2622 |
| [20_bad_comic_link_not_found.png](20_bad_comic_link_not_found.png) | `integration_test/comic_deeplink_test.dart` | downscaled from 1206x2622 |
| [10_home.png](10_home.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [11_characters_list.png](11_characters_list.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [12_preview_related_comics.png](12_preview_related_comics.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [13_comic_page.png](13_comic_page.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [14_sign_in_form.png](14_sign_in_form.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [15_favourite_saved.png](15_favourite_saved.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [16_comic_cast.png](16_comic_cast.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [17_cast_member_profile.png](17_cast_member_profile.png) | `integration_test/comics_journey_test.dart` | downscaled from 1206x2622 |
| [62_cold_bad_comic_not_found.png](62_cold_bad_comic_not_found.png) | `integration_test/not_found_cold_bad_comic_test.dart` | downscaled from 1206x2622 |
| [62b_cold_bad_comic_go_home.png](62b_cold_bad_comic_go_home.png) | `integration_test/not_found_cold_bad_comic_test.dart` | downscaled from 1206x2622 |
| [60_cold_nope_not_found.png](60_cold_nope_not_found.png) | `integration_test/not_found_cold_test.dart` | downscaled from 1206x2622 |
| [60b_cold_nope_back_is_home.png](60b_cold_nope_back_is_home.png) | `integration_test/not_found_cold_test.dart` | downscaled from 1206x2622 |
| [61_running_bad_comic_not_found.png](61_running_bad_comic_not_found.png) | `integration_test/not_found_cold_test.dart` | downscaled from 1206x2622 |
| [61b_running_go_home.png](61b_running_go_home.png) | `integration_test/not_found_cold_test.dart` | downscaled from 1206x2622 |
| [36b_guard_sign_in_form.png](36b_guard_sign_in_form.png) | `integration_test/reading_list_deeplink_test.dart` | downscaled from 1206x2622 |
| [37_deep_link_new_list.png](37_deep_link_new_list.png) | `integration_test/reading_list_deeplink_test.dart` | downscaled from 1206x2622 |
| [37b_back_from_new_list_is_home.png](37b_back_from_new_list_is_home.png) | `integration_test/reading_list_deeplink_test.dart` | downscaled from 1206x2622 |
| [37c_editor_after_link_replaced_it.png](37c_editor_after_link_replaced_it.png) | `integration_test/reading_list_deeplink_test.dart` | downscaled from 1206x2622 |
| [38_link_edit_list.png](38_link_edit_list.png) | `integration_test/reading_list_deeplink_test.dart` | downscaled from 1206x2622 |
| [30_home_new_reading_list.png](30_home_new_reading_list.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [31_sign_in_form.png](31_sign_in_form.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [32_step1_blocked.png](32_step1_blocked.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [33_step1_details.png](33_step1_details.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [34_step2_comics.png](34_step2_comics.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [35_step3_review.png](35_step3_review.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [36_home_list_created.png](36_home_list_created.png) | `integration_test/reading_list_journey_test.dart` | downscaled from 1206x2622 |
| [36_deep_link_search.png](36_deep_link_search.png) | `integration_test/search_deeplink_test.dart` | downscaled from 1206x2622 |
| [36b_back_from_search_is_home.png](36b_back_from_search_is_home.png) | `integration_test/search_deeplink_test.dart` | downscaled from 1206x2622 |
| [37_link_to_running_app_search.png](37_link_to_running_app_search.png) | `integration_test/search_deeplink_test.dart` | downscaled from 1206x2622 |
| [30_home_search_entry.png](30_home_search_entry.png) | `integration_test/search_journey_test.dart` | downscaled from 1206x2622 |
| [31_search_opened.png](31_search_opened.png) | `integration_test/search_journey_test.dart` | downscaled from 1206x2622 |
| [32_search_results_grouped.png](32_search_results_grouped.png) | `integration_test/search_journey_test.dart` | downscaled from 1206x2622 |
| [33_search_comics_chip.png](33_search_comics_chip.png) | `integration_test/search_journey_test.dart` | downscaled from 1206x2622 |
| [34_comic_from_search.png](34_comic_from_search.png) | `integration_test/search_journey_test.dart` | downscaled from 1206x2622 |
| [35_recent_searches.png](35_recent_searches.png) | `integration_test/search_journey_test.dart` | downscaled from 1206x2622 |
| [68_deep_link_settings.png](68_deep_link_settings.png) | `integration_test/settings_deeplink_test.dart` | downscaled from 1206x2622 |
| [68b_back_from_appearance_is_settings.png](68b_back_from_appearance_is_settings.png) | `integration_test/settings_deeplink_test.dart` | downscaled from 1206x2622 |
| [68c_back_from_settings_is_home.png](68c_back_from_settings_is_home.png) | `integration_test/settings_deeplink_test.dart` | downscaled from 1206x2622 |
| [59_settings_index.png](59_settings_index.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [60_settings_appearance.png](60_settings_appearance.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [61_settings_dark.png](61_settings_dark.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [61b_settings_index_dark.png](61b_settings_index_dark.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [62_home_dark.png](62_home_dark.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [63_characters_dark.png](63_characters_dark.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [64_relaunched_still_dark.png](64_relaunched_still_dark.png) | `integration_test/settings_journey_test.dart` | downscaled from 1206x2622 |
| [65_sync_sign_in_form.png](65_sync_sign_in_form.png) | `integration_test/settings_signed_in_test.dart` | downscaled from 1206x2622 |
| [66_signed_in_light_synced.png](66_signed_in_light_synced.png) | `integration_test/settings_signed_in_test.dart` | downscaled from 1206x2622 |
| [67_relaunched_still_light.png](67_relaunched_still_light.png) | `integration_test/settings_signed_in_test.dart` | downscaled from 1206x2622 |
| [48_deep_link_category.png](48_deep_link_category.png) | `integration_test/store_category_deeplink_test.dart` | downscaled from 1206x2622 |
| [48b_back_from_category_is_store.png](48b_back_from_category_is_store.png) | `integration_test/store_category_deeplink_test.dart` | downscaled from 1206x2622 |
| [48c_back_from_store_is_home.png](48c_back_from_store_is_home.png) | `integration_test/store_category_deeplink_test.dart` | downscaled from 1206x2622 |
| [47_deep_link_store.png](47_deep_link_store.png) | `integration_test/store_deeplink_test.dart` | downscaled from 1206x2622 |
| [47b_back_from_store_is_home.png](47b_back_from_store_is_home.png) | `integration_test/store_deeplink_test.dart` | downscaled from 1206x2622 |
| [40_home_store_entry.png](40_home_store_entry.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [41_store_sections.png](41_store_sections.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [42_store_lower_sections.png](42_store_lower_sections.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [43_comic_from_deal.png](43_comic_from_deal.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [44_back_to_store.png](44_back_to_store.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [45_category_heroes.png](45_category_heroes.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [46_category_page_two.png](46_category_page_two.png) | `integration_test/store_journey_test.dart` | downscaled from 1206x2622 |
| [67_deep_link_round.png](67_deep_link_round.png) | `integration_test/trivia_deeplink_test.dart` | downscaled from 1206x2622 |
| [68_deep_link_results.png](68_deep_link_results.png) | `integration_test/trivia_deeplink_test.dart` | downscaled from 1206x2622 |
| [68b_back_from_round_is_setup.png](68b_back_from_round_is_setup.png) | `integration_test/trivia_deeplink_test.dart` | downscaled from 1206x2622 |
| [68c_back_from_setup_is_home.png](68c_back_from_setup_is_home.png) | `integration_test/trivia_deeplink_test.dart` | downscaled from 1206x2622 |
| [60_home_trivia_entry.png](60_home_trivia_entry.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
| [61_setup_characters_hard.png](61_setup_characters_hard.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
| [62_question_1.png](62_question_1.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
| [63_question_4_timed_out.png](63_question_4_timed_out.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
| [64_question_2_revealed.png](64_question_2_revealed.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
| [65_results.png](65_results.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
| [66_results_charts.png](66_results_charts.png) | `integration_test/trivia_journey_test.dart` | downscaled from 1206x2622 |
