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

import './step/i_dont_see_the_team_preview.dart';
import './step/i_open_the_teams_list.dart';
import './step/i_scroll_the_teams_list_until_i_see.dart';
import './step/i_scroll_the_teams_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_teams_in_name_order_with_their_bundled_art.dart';
import './step/i_see_the_team_preview_for.dart';
import './step/the_app_was_asked_to_open_team.dart';
import './step/the_teams_list_keeps_its_scroll_position.dart';
import './step/the_teams_list_shows_teams.dart';

void main() {
  group('''Browse teams''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.teams');
    }

    mcTestWidgets('''The first page lists 20 teams in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTeamsList(tester);
      await iSee(tester, 'Teams');
      await theBackendReceived(tester, 'GET /v1/teams?offset=0&limit=20');
      await iSeeTheFirstTeamsInNameOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-teams_list-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheTeamsList(tester);
      await iScrollTheTeamsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/teams?offset=20&limit=20',
      );
      await theTeamsListShowsTeams(tester, 40);
    }, tags: ['MC-teams_list-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheTeamsList(tester);
      await iTap(tester, 'Amber Guild');
      await iSeeTheTeamPreviewFor(tester, 'Amber Guild');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenTeam(tester, 'Amber Guild');
    }, tags: ['MC-teams_list-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTeamsList(tester);
        await iScrollTheTeamsListUntilISee(tester, 'Copper Wardens');
        await iTap(tester, 'Copper Wardens');
        await iSwipeBack(tester);
        await iDontSeeTheTeamPreview(tester);
        await theTeamsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-teams_list-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/teams', 'server_error');
      await iOpenTheTeamsList(tester);
      await iSee(tester, 'Teams could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Amber Brigade');
    }, tags: ['MC-teams_list-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheTeamsList(tester);
        await iTap(tester, 'Amber Guild');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-teams_list-06'],
    );
    mcTestWidgets(
      '''Tapping a team previews that team ('Amber Compact', 'Amber Compact')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTeamsList(tester);
        await iTap(tester, 'Amber Compact');
        await iSeeTheTeamPreviewFor(tester, 'Amber Compact');
      },
      tags: ['MC-teams_list-08'],
    );
    mcTestWidgets(
      '''Tapping a team previews that team ('Amber Circle', 'Amber Circle')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheTeamsList(tester);
        await iTap(tester, 'Amber Circle');
        await iSeeTheTeamPreviewFor(tester, 'Amber Circle');
      },
      tags: ['MC-teams_list-08'],
    );
  });
}
