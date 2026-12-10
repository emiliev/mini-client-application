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

import './step/i_dont_see_the_alert_preview.dart';
import './step/i_open_the_alerts_list.dart';
import './step/i_scroll_the_alerts_list_until_i_see.dart';
import './step/i_scroll_the_alerts_list_until_the_next_page_loads.dart';
import './step/i_see_the_alert_preview_for.dart';
import './step/i_see_the_first_alerts_in_headline_order_with_their_bundled_art.dart';
import './step/the_alerts_list_keeps_its_scroll_position.dart';
import './step/the_alerts_list_shows_alerts.dart';
import './step/the_app_was_asked_to_open_alert.dart';

void main() {
  group('''Browse alerts''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.alerts');
    }

    mcTestWidgets('''The first page lists 24 alerts in headline order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAlertsList(tester);
      await iSee(tester, 'Inbox');
      await theBackendReceived(tester, 'GET /v1/alerts?offset=0&limit=24');
      await iSeeTheFirstAlertsInHeadlineOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-notifications_inbox-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheAlertsList(tester);
      await iScrollTheAlertsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/alerts?offset=24&limit=24',
      );
      await theAlertsListShowsAlerts(tester, 48);
    }, tags: ['MC-notifications_inbox-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAlertsList(tester);
      await iTap(tester, 'Club news in your shelf');
      await iSeeTheAlertPreviewFor(tester, 'Club news in your shelf');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenAlert(tester, 'Club news in your shelf');
    }, tags: ['MC-notifications_inbox-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAlertsList(tester);
        await iScrollTheAlertsListUntilISee(tester, 'Price drop on your list');
        await iTap(tester, 'Price drop on your list');
        await iSwipeBack(tester);
        await iDontSeeTheAlertPreview(tester);
        await theAlertsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-notifications_inbox-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/alerts', 'server_error');
      await iOpenTheAlertsList(tester);
      await iSee(tester, 'Alerts could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Club news for you');
    }, tags: ['MC-notifications_inbox-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheAlertsList(tester);
        await iTap(tester, 'Club news in your shelf');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-notifications_inbox-06'],
    );
    mcTestWidgets(
      '''Tapping a alert previews that alert ('Club news in your shelf', 'Club news in your shelf')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAlertsList(tester);
        await iTap(tester, 'Club news in your shelf');
        await iSeeTheAlertPreviewFor(tester, 'Club news in your shelf');
      },
      tags: ['MC-notifications_inbox-08'],
    );
    mcTestWidgets(
      '''Tapping a alert previews that alert ('Club news for you', 'Club news for you')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAlertsList(tester);
        await iTap(tester, 'Club news for you');
        await iSeeTheAlertPreviewFor(tester, 'Club news for you');
      },
      tags: ['MC-notifications_inbox-08'],
    );
  });
}
