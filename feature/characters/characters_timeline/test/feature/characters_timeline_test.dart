// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_received.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_moment.dart';
import './step/i_open_moment_on_two_pages.dart';
import './step/i_tap_on_page.dart';
import './step/moment_is_a_favourite_of.dart';
import './step/page_shows.dart';
import './step/signing_in_is_cancelled.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_favourite_toggle_shows_enabled_and_on.dart';

void main() {
  group('''A moment's page''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.moments');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets('''The page loads the moment''', (tester) async {
      await bddSetUp(tester);
      await iOpenMoment(tester, 370000);
      await theBackendReceived(tester, 'GET /v1/moments/370000');
      await iSee(tester, 'The Bridge Bargain');
      await iSee(tester, 'Add to favourites');
    }, tags: ['MC-characters_timeline-01', 'smoke']);
    mcTestWidgets('''An unknown moment says so''', (tester) async {
      await bddSetUp(tester);
      await iOpenMoment(tester, 379665);
      await iSee(tester, 'Moment not found');
    }, tags: ['MC-characters_timeline-02']);
    mcTestWidgets('''A failed load offers Retry''', (tester) async {
      await bddSetUp(tester);
      await theBackendFailsWith(
        tester,
        'GET /v1/moments/370000',
        'server_error',
      );
      await iOpenMoment(tester, 370000);
      await iSee(tester, 'The moment could not be loaded');
      await theBackendRecovers(tester);
      await iTap(tester, 'Retry');
      await iSee(tester, 'The Bridge Bargain');
    }, tags: ['MC-characters_timeline-03']);
    mcTestWidgets('''A signed-in reader favourites the moment''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenMoment(tester, 370000);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theFavouriteToggleShowsEnabledAndOn(
        tester,
        'Remove from favourites',
      );
      await momentIsAFavouriteOf(tester, 370000, 'collector@mini-client.test');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
    }, tags: ['MC-characters_timeline-04']);
    mcTestWidgets(
      '''Backing out of sign-in changes nothing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenMoment(tester, 370000);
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
      tags: ['MC-characters_timeline-05'],
    );
    mcTestWidgets('''In German the toggle comes from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenMoment(tester, 370000);
      await iSee(tester, 'Zu Favoriten hinzufügen');
    }, tags: ['MC-characters_timeline-06']);
    mcTestWidgets('''Two pages of the same moment agree on the favourite''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenMomentOnTwoPages(tester, 370000);
      await iTapOnPage(tester, 'Add to favourites', 1);
      await pageShows(tester, 2, 'Remove from favourites');
    }, tags: ['MC-characters_timeline-07']);
  });
}
