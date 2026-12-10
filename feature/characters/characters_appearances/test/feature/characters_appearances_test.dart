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

import './step/i_dont_see_the_appearance_preview.dart';
import './step/i_open_the_appearances_list.dart';
import './step/i_scroll_the_appearances_list_until_i_see.dart';
import './step/i_scroll_the_appearances_list_until_the_next_page_loads.dart';
import './step/i_see_the_appearance_preview_for.dart';
import './step/i_see_the_first_appearances_in_title_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_appearance.dart';
import './step/the_appearances_list_keeps_its_scroll_position.dart';
import './step/the_appearances_list_shows_appearances.dart';

void main() {
  group('''Browse appearances''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.appearances');
    }

    mcTestWidgets('''The first page lists 20 appearances in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAppearancesList(tester);
      await iSee(tester, 'Appearances');
      await theBackendReceived(tester, 'GET /v1/appearances?offset=0&limit=20');
      await iSeeTheFirstAppearancesInTitleOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-characters_appearances-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheAppearancesList(tester);
      await iScrollTheAppearancesListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/appearances?offset=20&limit=20',
      );
      await theAppearancesListShowsAppearances(tester, 40);
    }, tags: ['MC-characters_appearances-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAppearancesList(tester);
      await iTap(tester, 'Ashfall #4');
      await iSeeTheAppearancePreviewFor(tester, 'Ashfall #4');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenAppearance(tester, 'Ashfall #4');
    }, tags: ['MC-characters_appearances-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearancesList(tester);
        await iScrollTheAppearancesListUntilISee(tester, 'Duskline #5');
        await iTap(tester, 'Duskline #5');
        await iSwipeBack(tester);
        await iDontSeeTheAppearancePreview(tester);
        await theAppearancesListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-characters_appearances-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/appearances', 'server_error');
      await iOpenTheAppearancesList(tester);
      await iSee(tester, 'Appearances could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashfall #1');
    }, tags: ['MC-characters_appearances-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheAppearancesList(tester);
        await iTap(tester, 'Ashfall #4');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-characters_appearances-06'],
    );
    mcTestWidgets(
      '''Tapping a appearance previews that appearance ('Ashfall #3', 'Ashfall #3')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearancesList(tester);
        await iTap(tester, 'Ashfall #3');
        await iSeeTheAppearancePreviewFor(tester, 'Ashfall #3');
      },
      tags: ['MC-characters_appearances-08'],
    );
    mcTestWidgets(
      '''Tapping a appearance previews that appearance ('Ashfall #1', 'Ashfall #1')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearancesList(tester);
        await iTap(tester, 'Ashfall #1');
        await iSeeTheAppearancePreviewFor(tester, 'Ashfall #1');
      },
      tags: ['MC-characters_appearances-08'],
    );
  });
}
