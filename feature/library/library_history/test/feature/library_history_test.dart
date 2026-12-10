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

import './step/i_dont_see_the_visit_preview.dart';
import './step/i_open_the_visits_list.dart';
import './step/i_scroll_the_visits_list_until_i_see.dart';
import './step/i_scroll_the_visits_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_visits_in_title_order_with_their_bundled_art.dart';
import './step/i_see_the_visit_preview_for.dart';
import './step/the_app_was_asked_to_open_visit.dart';
import './step/the_visits_list_keeps_its_scroll_position.dart';
import './step/the_visits_list_shows_visits.dart';

void main() {
  group('''Browse visits''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'library.visits');
    }

    mcTestWidgets('''The first page lists 24 visits in title order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheVisitsList(tester);
      await iSee(tester, 'Recently viewed');
      await theBackendReceived(tester, 'GET /v1/visits?offset=0&limit=24');
      await iSeeTheFirstVisitsInTitleOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-library_history-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheVisitsList(tester);
      await iScrollTheVisitsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/visits?offset=24&limit=24',
      );
      await theVisitsListShowsVisits(tester, 48);
    }, tags: ['MC-library_history-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheVisitsList(tester);
      await iTap(tester, 'Cloudgate page 2');
      await iSeeTheVisitPreviewFor(tester, 'Cloudgate page 2');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenVisit(tester, 'Cloudgate page 2');
    }, tags: ['MC-library_history-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheVisitsList(tester);
        await iScrollTheVisitsListUntilISee(tester, 'Foxglove page 3');
        await iTap(tester, 'Foxglove page 3');
        await iSwipeBack(tester);
        await iDontSeeTheVisitPreview(tester);
        await theVisitsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-library_history-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/visits', 'server_error');
      await iOpenTheVisitsList(tester);
      await iSee(tester, 'Visits could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Cloudgate page 1');
    }, tags: ['MC-library_history-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheVisitsList(tester);
        await iTap(tester, 'Cloudgate page 2');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-library_history-06'],
    );
    mcTestWidgets(
      '''Tapping a visit previews that visit ('Cloudgate page 1', 'Cloudgate page 1')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheVisitsList(tester);
        await iTap(tester, 'Cloudgate page 1');
        await iSeeTheVisitPreviewFor(tester, 'Cloudgate page 1');
      },
      tags: ['MC-library_history-08'],
    );
    mcTestWidgets(
      '''Tapping a visit previews that visit ('Cloudgate page 2', 'Cloudgate page 2')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheVisitsList(tester);
        await iTap(tester, 'Cloudgate page 2');
        await iSeeTheVisitPreviewFor(tester, 'Cloudgate page 2');
      },
      tags: ['MC-library_history-08'],
    );
  });
}
