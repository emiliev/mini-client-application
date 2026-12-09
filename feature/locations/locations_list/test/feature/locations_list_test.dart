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

import './step/i_dont_see_the_location_preview.dart';
import './step/i_open_the_locations_list.dart';
import './step/i_scroll_the_locations_list_until_i_see.dart';
import './step/i_scroll_the_locations_list_until_the_next_page_loads.dart';
import './step/i_see_the_first_locations_in_name_order_with_their_bundled_art.dart';
import './step/i_see_the_location_preview_for.dart';
import './step/the_app_was_asked_to_open_location.dart';
import './step/the_locations_list_keeps_its_scroll_position.dart';
import './step/the_locations_list_shows_locations.dart';

void main() {
  group('''Browse locations''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.locations');
    }

    mcTestWidgets('''The first page lists 24 locations in name order''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheLocationsList(tester);
      await iSee(tester, 'Locations');
      await theBackendReceived(tester, 'GET /v1/locations?offset=0&limit=24');
      await iSeeTheFirstLocationsInNameOrderWithTheirBundledArt(tester, 24);
    }, tags: ['MC-locations_list-01', 'smoke']);
    mcTestWidgets('''Scrolling loads the next page once''', (tester) async {
      await bddSetUp(tester);
      await iOpenTheLocationsList(tester);
      await iScrollTheLocationsListUntilTheNextPageLoads(tester);
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/locations?offset=24&limit=24',
      );
      await theLocationsListShowsLocations(tester, 48);
    }, tags: ['MC-locations_list-02']);
    mcTestWidgets('''The preview hands over to the app exactly once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheLocationsList(tester);
      await iTap(tester, 'Ashen Bay');
      await iSeeTheLocationPreviewFor(tester, 'Ashen Bay');
      await iTap(tester, 'Open details');
      await theAppWasAskedToOpenLocation(tester, 'Ashen Bay');
    }, tags: ['MC-locations_list-03']);
    mcTestWidgets(
      '''Going back from the preview keeps the list where I left it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheLocationsList(tester);
        await iScrollTheLocationsListUntilISee(tester, 'Hollow Crossing');
        await iTap(tester, 'Hollow Crossing');
        await iSwipeBack(tester);
        await iDontSeeTheLocationPreview(tester);
        await theLocationsListKeepsItsScrollPosition(tester);
      },
      tags: ['MC-locations_list-04'],
    );
    mcTestWidgets('''A failed first page offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(tester, 'GET /v1/locations', 'server_error');
      await iOpenTheLocationsList(tester);
      await iSee(tester, 'Locations could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Ashen Bay');
    }, tags: ['MC-locations_list-05']);
    mcTestWidgets(
      '''In German the preview button comes from the German strings''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iOpenTheLocationsList(tester);
        await iTap(tester, 'Ashen Bay');
        await iSee(tester, 'Details öffnen');
      },
      tags: ['MC-locations_list-06'],
    );
    mcTestWidgets(
      '''Tapping a location previews that location ('Ashen Heights', 'Ashen Heights')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheLocationsList(tester);
        await iTap(tester, 'Ashen Heights');
        await iSeeTheLocationPreviewFor(tester, 'Ashen Heights');
      },
      tags: ['MC-locations_list-08'],
    );
    mcTestWidgets(
      '''Tapping a location previews that location ('Ashen Bay', 'Ashen Bay')''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheLocationsList(tester);
        await iTap(tester, 'Ashen Bay');
        await iSeeTheLocationPreviewFor(tester, 'Ashen Bay');
      },
      tags: ['MC-locations_list-08'],
    );
  });
}
