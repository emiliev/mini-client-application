// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/no_analytics_event_was_tracked.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/assertions/the_button_is_disabled.dart';
import 'package:mc_test_steps/assertions/the_session_belongs_to.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_answered_with.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with_once.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_received_with_the_bearer_of.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/signs_in_just_before_the_app_sends.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/another_page_announces_a_change_to.dart';
import './step/character_is_a_favourite_of.dart';
import './step/character_is_not_a_favourite_of.dart';
import './step/has_character_among_their_favourites.dart';
import './step/i_open_character.dart';
import './step/i_open_character_on_two_pages.dart';
import './step/i_tap_on_page.dart';
import './step/page_shows.dart';
import './step/signing_in_is_cancelled.dart';
import './step/signing_in_succeeds_as.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_app_announced_change_to.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_favourite_of_character_was_tracked_times.dart';
import './step/the_favourite_toggle_shows_enabled_and_on.dart';
import './step/the_session_ends_elsewhere.dart';
import './step/the_user_is_signed_out.dart';

void main() {
  group('''Favourite a character''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'characters.default');
      await theBackendServes(tester, 'comics.default');
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''Signed out, the favourite waits for sign-in and then saves it''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await theAppWasAskedToSignInTime(tester, 1);
        await iSee(tester, 'Add to favourites');
        await theButtonIsDisabled(tester, 'Add to favourites');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          '* /v1/me/favourites/:kind/:id',
        );
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await iSee(tester, 'Remove from favourites');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'PUT /v1/me/favourites/character/100002',
        );
        await theBackendReceivedWithTheBearerOf(
          tester,
          'PUT /v1/me/favourites/character/100002',
          'reader@mini-client.test',
        );
        await theBackendReceivedWithTheBearerOf(
          tester,
          'GET /v1/me/favourites/character/100002',
          'reader@mini-client.test',
        );
        await theBackendAnsweredWith(
          tester,
          'PUT /v1/me/favourites/character/100002',
          200,
        );
        await characterIsAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
        await theAppAnnouncedChangeTo(tester, 1, 'favourites');
        await theAnalyticsEventWasTrackedWith(
          tester,
          'character_favourited',
          const bdd.DataTable([
            ['key', 'json'],
            ['id', '100002'],
          ]),
        );
        await theFavouriteOfCharacterWasTrackedTimes(tester, 100002, 1);
      },
      tags: ['T-0067-AC3', 'smoke'],
    );
    mcTestWidgets(
      '''Signed out, backing out of sign-in changes nothing and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await signingInIsCancelled(tester);
        await iSee(tester, 'Add to favourites');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          '* /v1/me/favourites/:kind/:id',
        );
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me');
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await noAnalyticsEventWasTracked(tester);
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''Signed out, a double tap asks to sign in once and sends one request''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTapTwiceInQuickSuccession(tester, 'Add to favourites');
        await theAppWasAskedToSignInTime(tester, 1);
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await iSee(tester, 'Remove from favourites');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'PUT /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 1, 'favourites');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''Signed in, the toggle flips at once and a failed write rolls it back''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await theBackendHolds(tester, 'PUT /v1/me/favourites/character/100002');
        await theBackendFailsWith(
          tester,
          'PUT /v1/me/favourites/character/100002',
          'server_error',
        );
        await iTap(tester, 'Add to favourites');
        await iSee(tester, 'Remove from favourites');
        await theButtonIsDisabled(tester, 'Remove from favourites');
        await theBackendReleases(
          tester,
          'PUT /v1/me/favourites/character/100002',
        );
        await iSee(tester, 'Add to favourites');
        await iSee(
          tester,
          'Your favourites could not be updated. Please try again.',
        );
        await theAppWasAskedToSignInTime(tester, 0);
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await noAnalyticsEventWasTracked(tester);
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets('''Signed in, a removal that fails keeps the favourite''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenCharacter(tester, 100002);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
      await theBackendFailsWith(
        tester,
        'DELETE /v1/me/favourites/character/100002',
        'offline',
      );
      await iTap(tester, 'Remove from favourites');
      await iSee(tester, 'Remove from favourites');
      await iSee(
        tester,
        'Your favourites could not be updated. Please try again.',
      );
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
      await characterIsAFavouriteOf(tester, 100002, 'reader@mini-client.test');
      await theBackendRecovers(tester);
      await iTap(tester, 'Remove from favourites');
      await iSee(tester, 'Add to favourites');
      await iDontSee(
        tester,
        'Your favourites could not be updated. Please try again.',
      );
      await theAppAnnouncedChangeTo(tester, 2, 'favourites');
      await theFavouriteOfCharacterWasTrackedTimes(tester, 100002, 1);
      await characterIsNotAFavouriteOf(
        tester,
        100002,
        'reader@mini-client.test',
      );
    }, tags: ['T-0067-AC3']);
    mcTestWidgets('''Signed in, a double tap sends one request''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenCharacter(tester, 100002);
      await iTapTwiceInQuickSuccession(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'PUT /v1/me/favourites/character/100002',
      );
      await theBackendReceivedRequestsFor(
        tester,
        0,
        'DELETE /v1/me/favourites/character/100002',
      );
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
    }, tags: ['T-0067-AC3']);
    mcTestWidgets('''Signed in, the toggle shows a saved favourite''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await hasCharacterAmongTheirFavourites(
        tester,
        'reader@mini-client.test',
        100002,
      );
      await iOpenCharacter(tester, 100002);
      await iSee(tester, 'Remove from favourites');
      await theBackendReceivedRequestsFor(
        tester,
        1,
        'GET /v1/me/favourites/character/100002',
      );
      await theAppWasAskedToSignInTime(tester, 0);
    });
    mcTestWidgets(
      '''The seeded favourites of the reader show Remove from the start''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100000);
        await iSee(tester, 'Remove from favourites');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/me/favourites/character/100000',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/favourites/character/100000',
        );
        await noAnalyticsEventWasTracked(tester);
      },
    );
    mcTestWidgets('''A favourite that cannot be checked says so''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await theBackendFailsWith(
        tester,
        'GET /v1/me/favourites/character/100002',
        'server_error',
      );
      await iOpenCharacter(tester, 100002);
      await iSee(tester, 'Add to favourites');
      await iSee(tester, 'Your favourites could not be checked.');
      await theBackendRecovers(tester);
      await iTap(tester, 'Add to favourites');
      await iSee(tester, 'Remove from favourites');
      await characterIsAFavouriteOf(tester, 100002, 'reader@mini-client.test');
    }, tags: ['T-0067-AC3']);
    mcTestWidgets(
      '''In German the favourite labels and its error are German''',
      (tester) async {
        await bddSetUp(tester);
        await theDeviceLocaleIs(tester, 'de');
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Zu Favoriten hinzufügen');
        await iTap(tester, 'Zu Favoriten hinzufügen');
        await iSee(tester, 'Aus Favoriten entfernen');
        await theBackendFailsWith(
          tester,
          'DELETE /v1/me/favourites/character/100002',
          'server_error',
        );
        await iTap(tester, 'Aus Favoriten entfernen');
        await iSee(tester, 'Aus Favoriten entfernen');
        await iSee(
          tester,
          'Deine Favoriten konnten nicht aktualisiert werden. Bitte versuche es erneut.',
        );
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''The pseudo-locale renders the favourite error without overflow''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await theBackendFailsWith(
          tester,
          'PUT /v1/me/favourites/character/100002',
          'server_error',
        );
        await iOpenCharacter(tester, 100002);
        await iTap(tester, '[Àðð ţó ƒàvóúŕíţéš ~~~~~~~]');
        await iSee(
          tester,
          '[Ýóúŕ ƒàvóúŕíţéš çóúļð ñóţ ƀé úþðàţéð. Þļéàšé ţŕý àĝàíñ. ~~~~~~~~~~~~~~~~~~~~~~]',
        );
        await nothingOverflows(tester);
      },
      tags: ['T-0067-AC4', 'l10n'],
    );
    mcTestWidgets(
      '''Signed out, signing in as a user who already has the favourite writes nothing''',
      (tester) async {
        await bddSetUp(tester);
        await hasCharacterAmongTheirFavourites(
          tester,
          'reader@mini-client.test',
          100002,
        );
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await iSee(tester, 'Remove from favourites');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/me/favourites/character/100002',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/favourites/character/100002',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'DELETE /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await characterIsAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets('''A sign-in elsewhere shows that user's favourite''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await hasCharacterAmongTheirFavourites(
        tester,
        'reader@mini-client.test',
        100002,
      );
      await iOpenCharacter(tester, 100002);
      await iSee(tester, 'Add to favourites');
      await signsInElsewhere(tester, 'reader@mini-client.test');
      await iSee(tester, 'Remove from favourites');
      await theAppWasAskedToSignInTime(tester, 0);
    }, tags: ['T-0067-AC3']);
    mcTestWidgets(
      '''A sign-out elsewhere shows the character as not a favourite''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await iSee(tester, 'Remove from favourites');
        await theSessionEndsElsewhere(tester);
        await iSee(tester, 'Add to favourites');
        await theUserIsSignedOut(tester);
        await characterIsAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A rejected refresh during a write signs out and shows Add again''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await theBackendFailsWith(
          tester,
          'PUT /v1/me/favourites/character/100002',
          'unauthorized',
        );
        await theBackendFailsWith(
          tester,
          'POST /v1/auth/refresh',
          'unauthorized',
        );
        await iTap(tester, 'Add to favourites');
        await theAppFinishesWritingToStorage(tester);
        await iSee(tester, 'Add to favourites');
        await iDontSee(
          tester,
          'Your favourites could not be updated. Please try again.',
        );
        await theUserIsSignedOut(tester);
        await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/auth/refresh');
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''Signed out, a failed read after sign-in writes nothing and says so''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await theBackendFailsWith(
          tester,
          'GET /v1/me/favourites/character/100002',
          'server_error',
        );
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await iSee(tester, 'Your favourites could not be checked.');
        await iSee(tester, 'Add to favourites');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A sign-out while the flag is being read shows the signed-out view''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await hasCharacterAmongTheirFavourites(
          tester,
          'reader@mini-client.test',
          100002,
        );
        await theBackendHolds(tester, 'GET /v1/me/favourites/character/100002');
        await iOpenCharacter(tester, 100002);
        await theAppSends(tester, 'GET /v1/me/favourites/character/100002');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/me/favourites/character/100002',
        );
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(
          tester,
          'GET /v1/me/favourites/character/100002',
        );
        await iSee(tester, 'Add to favourites');
        await iDontSee(tester, 'Remove from favourites');
        await theUserIsSignedOut(tester);
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A sign-out during the read after sign-in writes nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await theBackendHolds(tester, 'GET /v1/me/favourites/character/100002');
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await theAppSends(tester, 'GET /v1/me/favourites/character/100002');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(
          tester,
          'GET /v1/me/favourites/character/100002',
        );
        await theAppFinishesWritingToStorage(tester);
        await iSee(tester, 'Add to favourites');
        await iDontSee(
          tester,
          'Your favourites could not be updated. Please try again.',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/favourites/character/100002',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'DELETE /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await theUserIsSignedOut(tester);
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''Another user signing in during the read after sign-in gets no write''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenCharacter(tester, 100002);
        await iTap(tester, 'Add to favourites');
        await theBackendHolds(tester, 'GET /v1/me/favourites/character/100002');
        await signingInSucceedsAs(tester, 'reader@mini-client.test');
        await theAppSends(tester, 'GET /v1/me/favourites/character/100002');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await theBackendReleases(
          tester,
          'GET /v1/me/favourites/character/100002',
        );
        await theAppFinishesWritingToStorage(tester);
        await iSee(tester, 'Add to favourites');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/favourites/character/100002',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'DELETE /v1/me/favourites/character/100002',
        );
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'collector@mini-client.test',
        );
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A sign-out during an in-flight write keeps the saved favourite and shows Add''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await theBackendHolds(tester, 'PUT /v1/me/favourites/character/100002');
        await iTap(tester, 'Add to favourites');
        await theAppSends(tester, 'PUT /v1/me/favourites/character/100002');
        await iSee(tester, 'Remove from favourites');
        await theSessionEndsElsewhere(tester);
        await theBackendReleases(
          tester,
          'PUT /v1/me/favourites/character/100002',
        );
        await theAppFinishesWritingToStorage(tester);
        await iSee(tester, 'Add to favourites');
        await iDontSee(
          tester,
          'Your favourites could not be updated. Please try again.',
        );
        await theUserIsSignedOut(tester);
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'PUT /v1/me/favourites/character/100002',
        );
        await characterIsAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
        await theAppAnnouncedChangeTo(tester, 1, 'favourites');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets('''Taps during a token refresh send no second write''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'reader@mini-client.test');
      await iOpenCharacter(tester, 100002);
      await theBackendFailsWithOnce(
        tester,
        'PUT /v1/me/favourites/character/100002',
        'unauthorized',
      );
      await theBackendHolds(tester, 'POST /v1/auth/refresh');
      await iTap(tester, 'Add to favourites');
      await theAppSends(tester, 'POST /v1/auth/refresh');
      await iTap(tester, 'Remove from favourites');
      await iTap(tester, 'Remove from favourites');
      await theBackendReleases(tester, 'POST /v1/auth/refresh');
      await theAppFinishesWritingToStorage(tester);
      await iSee(tester, 'Remove from favourites');
      await theBackendReceivedRequestsFor(
        tester,
        2,
        'PUT /v1/me/favourites/character/100002',
      );
      await theBackendReceivedRequestsFor(
        tester,
        0,
        'DELETE /v1/me/favourites/character/100002',
      );
      await theBackendReceivedRequestsFor(tester, 1, 'POST /v1/auth/refresh');
      await theAppAnnouncedChangeTo(tester, 1, 'favourites');
      await characterIsAFavouriteOf(tester, 100002, 'reader@mini-client.test');
    }, tags: ['T-0067-AC3']);
    mcTestWidgets(
      '''A switch to another user elsewhere shows that user's flag''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await hasCharacterAmongTheirFavourites(
          tester,
          'reader@mini-client.test',
          100002,
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Remove from favourites');
        await signsInElsewhere(tester, 'collector@mini-client.test');
        await iSee(tester, 'Add to favourites');
        await iTap(tester, 'Add to favourites');
        await iSee(tester, 'Remove from favourites');
        await characterIsAFavouriteOf(
          tester,
          100002,
          'collector@mini-client.test',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'DELETE /v1/me/favourites/character/100002',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A user switch right before the favourite is sent sends nothing for the wrong user''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'PUT /v1/me/favourites/character/100002',
        );
        await iTap(tester, 'Add to favourites');
        await theAppFinishesWritingToStorage(tester);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PUT /v1/me/favourites/character/100002',
        );
        await theSessionBelongsTo(tester, 'collector@mini-client.test');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'DELETE /v1/me/favourites/character/100002',
        );
        await iSee(tester, 'Add to favourites');
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'collector@mini-client.test',
        );
        await characterIsNotAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A user switch right before the favourite is removed sends nothing for the wrong user''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await hasCharacterAmongTheirFavourites(
          tester,
          'reader@mini-client.test',
          100002,
        );
        await hasCharacterAmongTheirFavourites(
          tester,
          'collector@mini-client.test',
          100002,
        );
        await iOpenCharacter(tester, 100002);
        await iSee(tester, 'Remove from favourites');
        await signsInJustBeforeTheAppSends(
          tester,
          'collector@mini-client.test',
          'DELETE /v1/me/favourites/character/100002',
        );
        await iTap(tester, 'Remove from favourites');
        await theAppFinishesWritingToStorage(tester);
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'DELETE /v1/me/favourites/character/100002',
        );
        await characterIsAFavouriteOf(
          tester,
          100002,
          'collector@mini-client.test',
        );
        await characterIsAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
        await theAppAnnouncedChangeTo(tester, 0, 'favourites');
        await theSessionBelongsTo(tester, 'collector@mini-client.test');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''Two pages of the same character agree after one of them writes''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacterOnTwoPages(tester, 100002);
        await pageShows(tester, 1, 'Add to favourites');
        await pageShows(tester, 2, 'Add to favourites');
        await iTapOnPage(tester, 'Add to favourites', 1);
        await pageShows(tester, 1, 'Remove from favourites');
        await pageShows(tester, 2, 'Remove from favourites');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'PUT /v1/me/favourites/character/100002',
        );
        await theBackendReceivedRequestsFor(
          tester,
          3,
          'GET /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 1, 'favourites');
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''An announcement that arrives during a write is applied when the write settles''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100002);
        await theBackendHolds(tester, 'PUT /v1/me/favourites/character/100002');
        await iTap(tester, 'Add to favourites');
        await theAppSends(tester, 'PUT /v1/me/favourites/character/100002');
        await anotherPageAnnouncesAChangeTo(tester, 'favourites');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/me/favourites/character/100002',
        );
        await theBackendReleases(
          tester,
          'PUT /v1/me/favourites/character/100002',
        );
        await theAppFinishesWritingToStorage(tester);
        await iSee(tester, 'Remove from favourites');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/me/favourites/character/100002',
        );
        await theAppAnnouncedChangeTo(tester, 2, 'favourites');
        await characterIsAFavouriteOf(
          tester,
          100002,
          'reader@mini-client.test',
        );
      },
      tags: ['T-0067-AC3'],
    );
    mcTestWidgets(
      '''A refresh caused by an announcement keeps the toggle as it was, enabled''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'reader@mini-client.test');
        await iOpenCharacter(tester, 100000);
        await theFavouriteToggleShowsEnabledAndOn(
          tester,
          'Remove from favourites',
        );
        await theBackendHolds(tester, 'GET /v1/me/favourites/character/100000');
        await anotherPageAnnouncesAChangeTo(tester, 'favourites');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'GET /v1/me/favourites/character/100000',
        );
        await theFavouriteToggleShowsEnabledAndOn(
          tester,
          'Remove from favourites',
        );
        await iDontSee(tester, 'Add to favourites');
        await theBackendReleases(
          tester,
          'GET /v1/me/favourites/character/100000',
        );
        await theFavouriteToggleShowsEnabledAndOn(
          tester,
          'Remove from favourites',
        );
      },
      tags: ['T-0067-AC3'],
    );
  });
}
