// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/mc_test_steps.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import './step/i_open_service.dart';
import './step/i_open_service_on_two_pages.dart';
import './step/i_tap_on_page.dart';
import './step/page_shows.dart';
import './step/service_is_a_favourite_of.dart';
import './step/signing_in_is_cancelled.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_favourite_toggle_shows_enabled_and_on.dart';

void main() {
  group('''A service's page''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'platform.services');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''The page loads the service''', (tester) async {
      await bddSetUp(tester);
      await iOpenService(tester, 620019);
      await theBackendReceived(tester, 'GET /v1/services/620019');
      await iSee(tester, 'Library index');
      await iSee(tester, 'Add to favourites');
    }, tags: ['MC-system_status-01', 'smoke']);
    mcTestWidgets('''An unknown service says so''', (tester) async {
      await bddSetUp(tester);
      await iOpenService(tester, 628138);
      await iSee(tester, 'Service not found');
    }, tags: ['MC-system_status-02']);
    mcTestWidgets('''A failed load offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/services/620019',
        'server_error',
      );
      await iOpenService(tester, 620019);
      await iSee(tester, 'The service could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'Library index');
    }, tags: ['MC-system_status-03']);
    mcTestWidgets('''A signed-in reader favourites the service''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenService(tester, 620019);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theFavouriteToggleShowsEnabledAndOn(
        tester,
        'Remove from favourites',
      );
      await serviceIsAFavouriteOf(tester, 620019, 'collector@mini-client.test');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
    }, tags: ['MC-system_status-04']);
    mcTestWidgets(
      '''Backing out of sign-in changes nothing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenService(tester, 620019);
        await iTap(tester, 'Add to favourites');
        await signingInIsCancelled(tester);
        await iSee(tester, 'Add to favourites');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          '* /v1/me/favourites/:kind/:id',
        );
      },
      tags: ['MC-system_status-05'],
    );
    mcTestWidgets('''In German the toggle comes from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenService(tester, 620019);
      await iSee(tester, 'Zu Favoriten hinzufügen');
    }, tags: ['MC-system_status-06']);
    mcTestWidgets('''Two pages of the same service agree on the favourite''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenServiceOnTwoPages(tester, 620019);
      await iTapOnPage(tester, 'Add to favourites', 1);
      await pageShows(tester, 2, 'Remove from favourites');
    }, tags: ['MC-system_status-07']);
  });
}
