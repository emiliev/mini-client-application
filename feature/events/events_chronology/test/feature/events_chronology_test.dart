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

import './step/i_dont_see_the_event_preview.dart';
import './step/i_open_the_events_list.dart';
import './step/i_scroll_the_events_list_until_i_see.dart';
import './step/i_scroll_the_events_list_until_the_next_page_loads.dart';
import './step/i_see_the_event_preview_for.dart';
import './step/i_see_the_first_events_in_name_order_with_their_bundled_art.dart';
import './step/the_app_was_asked_to_open_event.dart';
import './step/the_events_list_keeps_its_scroll_position.dart';
import './step/the_events_list_shows_events.dart';

void main() {
  group('''Browse events''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'events.events');
    }

    mcTestWidgets('''The first page lists 24 events in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheEventsList(tester);
      await iSee(tester, 'Chronology');
      await theBackendReceived(tester, 'GET /v1/events?offset=0&limit=24');
      await iSeeTheFirstEventsInNameOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-events_chronology-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheEventsList(tester);
      await iScrollTheEventsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/events?offset=24&limit=24',
      );
      await theEventsListShowsEvents(tester, 48);
    }, tags: ['MC-events_chronology-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheEventsList(tester);
      await iTap(tester, 'Ashen Harvest');
      await iSeeTheEventPreviewFor(tester, 'Ashen Harvest');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenEvent(tester, 'Ashen Harvest');
    }, tags: ['MC-events_chronology-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheEventsList(tester);
        await iScrollTheEventsListUntilISee(tester, 'Cobalt Convergence');
        await iTap(tester, 'Cobalt Convergence');
        await iSwipeBack(tester);
        await iDontSeeTheEventPreview(tester);
        await theEventsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-events_chronology-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/events', 'server_error');
      await iOpenTheEventsList(tester);
      await iSee(tester, 'Events could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashen Accord');
    }, tags: ['MC-events_chronology-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheEventsList(tester);
        await iTap(tester, 'Ashen Harvest');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-events_chronology-06'],
    );
    mcTestWidgets(
      '''Tapping a event previews that event ('Ashen Convergence', 'Ashen Convergence')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheEventsList(tester);
        await iTap(tester, 'Ashen Convergence');
        await iSeeTheEventPreviewFor(tester, 'Ashen Convergence');
      },
      tags: ['MC-events_chronology-08'],
    );
    mcTestWidgets(
      '''Tapping a event previews that event ('Ashen Accord', 'Ashen Accord')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheEventsList(tester);
        await iTap(tester, 'Ashen Accord');
        await iSeeTheEventPreviewFor(tester, 'Ashen Accord');
      },
      tags: ['MC-events_chronology-08'],
    );
  });
}
