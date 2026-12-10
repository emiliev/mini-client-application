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

import './step/i_dont_see_the_creator_preview.dart';
import './step/i_open_the_creators_list.dart';
import './step/i_scroll_the_creators_list_until_i_see.dart';
import './step/i_scroll_the_creators_list_until_the_next_page_loads.dart';
import './step/i_see_the_creator_preview_for.dart';
import './step/i_see_the_first_creators_in_name_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_creator.dart';
import './step/the_creators_list_keeps_its_scroll_position.dart';
import './step/the_creators_list_shows_creators.dart';

void main() {
  group('''Browse creators''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'comics.creators');
    }

    mcTestWidgets('''The first page lists 20 creators in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCreatorsList(tester);
      await iSee(tester, 'Creators');
      await theBackendReceived(tester, 'GET /v1/creators?offset=0&limit=20');
      await iSeeTheFirstCreatorsInNameOrderWithTheirBundledArt(tester, 20);
    }, tags: ['MC-creators_list-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheCreatorsList(tester);
      await iScrollTheCreatorsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/creators?offset=20&limit=20',
      );
      await theCreatorsListShowsCreators(tester, 40);
    }, tags: ['MC-creators_list-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheCreatorsList(tester);
      await iTap(tester, 'Ada Ashdown');
      await iSeeTheCreatorPreviewFor(tester, 'Ada Ashdown');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenCreator(tester, 'Ada Ashdown');
    }, tags: ['MC-creators_list-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCreatorsList(tester);
        await iScrollTheCreatorsListUntilISee(tester, 'Adrian Holloway');
        await iTap(tester, 'Adrian Holloway');
        await iSwipeBack(tester);
        await iDontSeeTheCreatorPreview(tester);
        await theCreatorsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-creators_list-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/creators', 'server_error');
      await iOpenTheCreatorsList(tester);
      await iSee(tester, 'Creators could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ada Ashdown');
    }, tags: ['MC-creators_list-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheCreatorsList(tester);
        await iTap(tester, 'Ada Ashdown');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-creators_list-06'],
    );
    mcTestWidgets(
      '''Tapping a creator previews that creator ('Ada Everly', 'Ada Everly')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCreatorsList(tester);
        await iTap(tester, 'Ada Everly');
        await iSeeTheCreatorPreviewFor(tester, 'Ada Everly');
      },
      tags: ['MC-creators_list-08'],
    );
    mcTestWidgets(
      '''Tapping a creator previews that creator ('Ada Calloway', 'Ada Calloway')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheCreatorsList(tester);
        await iTap(tester, 'Ada Calloway');
        await iSeeTheCreatorPreviewFor(tester, 'Ada Calloway');
      },
      tags: ['MC-creators_list-08'],
    );
  });
}
