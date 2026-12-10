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

import './step/i_dont_see_the_leader_preview.dart';
import './step/i_open_the_leaders_list.dart';
import './step/i_scroll_the_leaders_list_until_i_see.dart';
import './step/i_scroll_the_leaders_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_leaders_in_handle_order_with_their_bundled_art.dart';
import './step/i_see_the_leader_preview_for.dart';
import './step/the_app_was_asked_to_open_leader.dart';
import './step/the_leaders_list_keeps_its_scroll_position.dart';
import './step/the_leaders_list_shows_leaders.dart';

void main() {
  group('''Browse leaders''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'community.leaders');
    }

    mcTestWidgets('''The first page lists 20 leaders in handle order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheLeadersList(tester);
      await iSee(tester, 'Leaderboard');
      await theBackendReceived(tester, 'GET /v1/leaders?offset=0&limit=20');
      await iSeeTheFirstLeadersInHandleOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-community_leaderboard-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheLeadersList(tester);
      await iScrollTheLeadersListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/leaders?offset=20&limit=20',
      );
      await theLeadersListShowsLeaders(tester, 40);
    }, tags: ['MC-community_leaderboard-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheLeadersList(tester);
      await iTap(tester, 'Amber Lou');
      await iSeeTheLeaderPreviewFor(tester, 'Amber Lou');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenLeader(tester, 'Amber Lou');
    }, tags: ['MC-community_leaderboard-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheLeadersList(tester);
        await iScrollTheLeadersListUntilISee(tester, 'Midnight Owl');
        await iTap(tester, 'Midnight Owl');
        await iSwipeBack(tester);
        await iDontSeeTheLeaderPreview(tester);
        await theLeadersListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-community_leaderboard-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/leaders', 'server_error');
      await iOpenTheLeadersList(tester);
      await iSee(tester, 'Leaders could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Amber Collector');
    }, tags: ['MC-community_leaderboard-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheLeadersList(tester);
        await iTap(tester, 'Amber Lou');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-community_leaderboard-06'],
    );
    mcTestWidgets(
      '''Tapping a leader previews that leader ('Amber Fox', 'Amber Fox')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheLeadersList(tester);
        await iTap(tester, 'Amber Fox');
        await iSeeTheLeaderPreviewFor(tester, 'Amber Fox');
      },
      tags: ['MC-community_leaderboard-08'],
    );
    mcTestWidgets(
      '''Tapping a leader previews that leader ('Amber Lou', 'Amber Lou')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheLeadersList(tester);
        await iTap(tester, 'Amber Lou');
        await iSeeTheLeaderPreviewFor(tester, 'Amber Lou');
      },
      tags: ['MC-community_leaderboard-08'],
    );
  });
}
