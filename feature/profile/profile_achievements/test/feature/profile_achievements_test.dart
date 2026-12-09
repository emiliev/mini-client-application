// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_swipe_back.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_dont_see_the_achievement_preview.dart';
import './step/i_open_the_achievements_list.dart';
import './step/i_scroll_the_achievements_list_until_i_see.dart';
import './step/i_scroll_the_achievements_list_until_the_next_page_loads.dart';
import './step/i_see_the_achievement_preview_for.dart';
import './step/i_see_the_first_achievements_in_name_order_with_their_bundled_art.dart';
import './step/the_achievements_list_keeps_its_scroll_position.dart';
import './step/the_achievements_list_shows_achievements.dart';
import './step/the_app_was_asked_to_open_achievement.dart';

void main() {
  group('''Browse achievements''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.achievements');
    }

    mcTestWidgets('''The first page lists 24 achievements in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAchievementsList(tester);
      await iSee(tester, 'Achievements');
      await theBackendReceived(
        tester,
        'GET /v1/achievements?offset=0&limit=24',
      );
      await iSeeTheFirstAchievementsInNameOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-profile_achievements-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheAchievementsList(tester);
      await iScrollTheAchievementsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/achievements?offset=24&limit=24',
      );
      await theAchievementsListShowsAchievements(tester, 48);
    }, tags: ['MC-profile_achievements-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAchievementsList(tester);
      await iTap(tester, 'Bronze Collector');
      await iSeeTheAchievementPreviewFor(tester, 'Bronze Collector');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenAchievement(tester, 'Bronze Collector');
    }, tags: ['MC-profile_achievements-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAchievementsList(tester);
        await iScrollTheAchievementsListUntilISee(tester, 'Iron Archivist');
        await iTap(tester, 'Iron Archivist');
        await iSwipeBack(tester);
        await iDontSeeTheAchievementPreview(tester);
        await theAchievementsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-profile_achievements-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/achievements', 'server_error');
      await iOpenTheAchievementsList(tester);
      await iSee(tester, 'Achievements could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Bronze Archivist');
    }, tags: ['MC-profile_achievements-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheAchievementsList(tester);
        await iTap(tester, 'Bronze Collector');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-profile_achievements-06'],
    );
    mcTestWidgets(
      '''Tapping a achievement previews that achievement ('Bronze Collector', 'Bronze Collector')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAchievementsList(tester);
        await iTap(tester, 'Bronze Collector');
        await iSeeTheAchievementPreviewFor(tester, 'Bronze Collector');
      },
      tags: ['MC-profile_achievements-08'],
    );
    mcTestWidgets(
      '''Tapping a achievement previews that achievement ('Bronze Binge Reader', 'Bronze Binge Reader')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAchievementsList(tester);
        await iTap(tester, 'Bronze Binge Reader');
        await iSeeTheAchievementPreviewFor(tester, 'Bronze Binge Reader');
      },
      tags: ['MC-profile_achievements-08'],
    );
  });
}
