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

import './step/i_dont_see_the_request_preview.dart';
import './step/i_open_the_requests_list.dart';
import './step/i_scroll_the_requests_list_until_i_see.dart';
import './step/i_scroll_the_requests_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_requests_in_name_order_with_their_bundled_art.dart';
import './step/i_see_the_request_preview_for.dart';
import './step/the_app_was_asked_to_open_request.dart';
import './step/the_requests_list_keeps_its_scroll_position.dart';
import './step/the_requests_list_shows_requests.dart';

void main() {
  group('''Browse requests''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'platform.requests');
    }

    mcTestWidgets('''The first page lists 24 requests in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRequestsList(tester);
      await iSee(tester, 'Network inspector');
      await theBackendReceived(tester, 'GET /v1/requests?offset=0&limit=24');
      await iSeeTheFirstRequestsInNameOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-developer_network_inspector-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheRequestsList(tester);
      await iScrollTheRequestsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/requests?offset=24&limit=24',
      );
      await theRequestsListShowsRequests(tester, 48);
    }, tags: ['MC-developer_network_inspector-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheRequestsList(tester);
      await iTap(tester, 'DELETE /v1/characters');
      await iSeeTheRequestPreviewFor(tester, 'DELETE /v1/characters');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenRequest(tester, 'DELETE /v1/characters');
    }, tags: ['MC-developer_network_inspector-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRequestsList(tester);
        await iScrollTheRequestsListUntilISee(tester, 'OPTIONS /v1/comics');
        await iTap(tester, 'OPTIONS /v1/comics');
        await iSwipeBack(tester);
        await iDontSeeTheRequestPreview(tester);
        await theRequestsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-developer_network_inspector-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/requests', 'server_error');
      await iOpenTheRequestsList(tester);
      await iSee(tester, 'Requests could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'DELETE /v1/characters');
    }, tags: ['MC-developer_network_inspector-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheRequestsList(tester);
        await iTap(tester, 'DELETE /v1/characters');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-developer_network_inspector-06'],
    );
    mcTestWidgets(
      '''Tapping a request previews that request ('DELETE /v1/characters', 'DELETE /v1/characters')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRequestsList(tester);
        await iTap(tester, 'DELETE /v1/characters');
        await iSeeTheRequestPreviewFor(tester, 'DELETE /v1/characters');
      },
      tags: ['MC-developer_network_inspector-08'],
    );
    mcTestWidgets(
      '''Tapping a request previews that request ('DELETE /v1/events', 'DELETE /v1/events')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheRequestsList(tester);
        await iTap(tester, 'DELETE /v1/events');
        await iSeeTheRequestPreviewFor(tester, 'DELETE /v1/events');
      },
      tags: ['MC-developer_network_inspector-08'],
    );
  });
}
