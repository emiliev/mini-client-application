// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/the_screens_tracked_are.dart';
import 'package:mc_test_steps/assertions/errors_were_reported.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/i_see_the_texts.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/assertions/the_session_belongs_to.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_fails_with.dart';
import 'package:mc_test_steps/backend/the_backend_holds.dart';
import 'package:mc_test_steps/backend/the_backend_holds_the_next.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_settings.dart';
import './step/i_scroll_through_the_settings.dart';
import './step/signing_in_fails.dart';
import './step/signing_in_is_cancelled.dart';
import './step/signing_in_succeeds_as.dart';
import './step/signing_out_fails.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_app_ends_the_session_and_waits_for_the_server.dart';
import './step/the_app_finishes_waiting_for_the_server.dart';
import './step/the_app_signs_the_user_out.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_app_was_asked_to_sign_in_times.dart';
import './step/the_app_was_asked_to_sign_out_time.dart';
import './step/the_app_was_asked_to_sign_out_times.dart';
import './step/the_appearance_settings_were_opened_time.dart';
import './step/the_button_is_enabled.dart';
import './step/the_row_reads.dart';
import './step/the_session_ends_elsewhere.dart';
import './step/the_theme_mode_is_changed_elsewhere_to.dart';

void main() {
  group('''Settings''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''Signed out, the index shows Not signed in with Sign in, Appearance with its theme, and About''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSettings(tester);
        await iSee(tester, 'Settings');
        await iSee(tester, 'Not signed in');
        await iSee(tester, 'Sign in');
        await iDontSee(tester, 'Sign out');
        await iSee(tester, 'Appearance');
        await theRowReads(tester, 'appearance', 'System');
        await iSee(tester, 'Build');
        await theRowReads(tester, 'about.version', 'test');
        await iSee(tester, 'Mocked backend seed');
        await theRowReads(tester, 'about.seed', '42');
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/me');
        await theScreensTrackedAre(tester, 'settings_home');
      },
      tags: ['T-0070-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''Signed in as the collector, the index shows the user and Sign out''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await iSee(tester, 'Signed in as Cole Collector');
        await theRowReads(tester, 'account', 'collector@mini-client.test');
        await iSee(tester, 'Sign out');
        await iDontSee(tester, 'Sign in');
        await iDontSee(tester, 'Not signed in');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me');
      },
      tags: ['T-0070-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''The profile cannot be read: the user is named by id, and the page still works''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await theBackendFailsWith(tester, 'GET /v1/me', 'server_error');
        await iOpenTheSettings(tester);
        await iSee(tester, 'Signed in as u-101');
        await iSee(tester, 'Sign out');
        await iSee(tester, 'Appearance');
        await noErrorWasReported(tester);
        await theBackendRecovers(tester);
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await iSee(tester, 'Signed in as Rhea Reader');
      },
      tags: ['T-0070-AC1'],
    );
    mcTestWidgets(
      '''The Appearance row shows the theme chosen elsewhere, also after a sign-out''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSettings(tester);
        await theThemeModeIsChangedElsewhereTo(tester, 'dark');
        await theRowReads(tester, 'appearance', 'Dark');
        await theThemeModeIsChangedElsewhereTo(tester, 'light');
        await theRowReads(tester, 'appearance', 'Light');
        await theThemeModeIsChangedElsewhereTo(tester, 'system');
        await theRowReads(tester, 'appearance', 'System');
      },
      tags: ['T-0070-AC1'],
    );
    mcTestWidgets(
      '''Sign in waits for the app, then the index shows the user''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSettings(tester);
        await iTap(tester, 'Sign in');
        await theAppWasAskedToSignInTime(tester, 1);
        await signingInSucceedsAs(tester, 'collector@mini-client.test');
        await iSee(tester, 'Signed in as Cole Collector');
        await iSee(tester, 'Sign out');
        await iDontSee(tester, 'Not signed in');
        await theBackendReceivedRequestsFor(tester, 1, 'GET /v1/me');
      },
      tags: ['T-0070-AC2', 'smoke'],
    );
    mcTestWidgets(
      '''Backing out of sign-in leaves the index signed out, and Sign in can be tapped again''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSettings(tester);
        await iTap(tester, 'Sign in');
        await signingInIsCancelled(tester);
        await iSee(tester, 'Not signed in');
        await iSee(tester, 'Sign in');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(tester, 0, 'GET /v1/me');
        await iTap(tester, 'Sign in');
        await theAppWasAskedToSignInTimes(tester, 2);
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets(
      '''A sign-in that breaks is reported, and Sign in can be tapped again''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSettings(tester);
        await iTap(tester, 'Sign in');
        await signingInFails(tester);
        await iSee(tester, 'Not signed in');
        await errorsWereReported(tester, 1);
        await iTap(tester, 'Sign in');
        await theAppWasAskedToSignInTimes(tester, 2);
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets('''A double tap on Sign in asks the app once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheSettings(tester);
      await iTapTwiceInQuickSuccession(tester, 'Sign in');
      await theAppWasAskedToSignInTime(tester, 1);
      await signingInIsCancelled(tester);
      await iSee(tester, 'Sign in');
    }, tags: ['T-0070-AC2']);
    mcTestWidgets(
      '''Sign out ends the session, and the index shows Not signed in''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await iTap(tester, 'Sign out');
        await theAppWasAskedToSignOutTime(tester, 1);
        await theAppSignsTheUserOut(tester);
        await iSee(tester, 'Not signed in');
        await iSee(tester, 'Sign in');
        await iDontSee(tester, 'Signed in as Cole Collector');
        await iDontSee(tester, 'Sign out');
      },
      tags: ['T-0070-AC2', 'smoke'],
    );
    mcTestWidgets(
      '''The server is slow to answer the sign-out: the index shows Not signed in at once, with Sign in enabled''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHolds(tester, 'POST /v1/auth/sign-out');
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await iTap(tester, 'Sign out');
        await theAppEndsTheSessionAndWaitsForTheServer(tester);
        await iSee(tester, 'Not signed in');
        await theButtonIsEnabled(tester, 'Sign in');
        await theBackendReleases(tester, 'POST /v1/auth/sign-out');
        await theAppFinishesWaitingForTheServer(tester);
        await iSee(tester, 'Not signed in');
        await theButtonIsEnabled(tester, 'Sign in');
        await theAppWasAskedToSignOutTime(tester, 1);
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets('''A double tap on Sign out asks the app once''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenTheSettings(tester);
      await iTapTwiceInQuickSuccession(tester, 'Sign out');
      await theAppWasAskedToSignOutTime(tester, 1);
      await theAppSignsTheUserOut(tester);
      await iSee(tester, 'Not signed in');
    }, tags: ['T-0070-AC2']);
    mcTestWidgets(
      '''A sign-out that breaks is reported, and the user stays signed in''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await iTap(tester, 'Sign out');
        await signingOutFails(tester);
        await iSee(tester, 'Signed in as Cole Collector');
        await iSee(tester, 'Sign out');
        await errorsWereReported(tester, 1);
        await iTap(tester, 'Sign out');
        await theAppWasAskedToSignOutTimes(tester, 2);
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets(
      '''The session ends elsewhere: the index shows Not signed in''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await theSessionEndsElsewhere(tester);
        await iSee(tester, 'Not signed in');
        await iSee(tester, 'Sign in');
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets(
      '''Another user signs in while the index is open: it shows the new user''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await iSee(tester, 'Signed in as Rhea Reader');
        await iSee(tester, 'reader@mini-client.test');
        await iDontSee(tester, 'Signed in as Cole Collector');
        await theSessionBelongsTo(tester, 'reader@mini-client.test');
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets(
      '''The user switches while the first profile read is on its way: the late answer is dropped''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/me');
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await theAppSends(tester, 'GET /v1/me');
        await iSee(tester, 'Signed in as u-101');
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await iSee(tester, 'Signed in as Rhea Reader');
        await theBackendReleases(tester, 'GET /v1/me');
        await iSee(tester, 'Signed in as Rhea Reader');
        await iDontSee(tester, 'Cole Collector');
        await iDontSee(tester, 'collector@mini-client.test');
        await theBackendReceivedRequestsFor(tester, 2, 'GET /v1/me');
        await noErrorWasReported(tester);
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets(
      '''Signing out while the profile read is on its way: the late answer does not bring the user back''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendHoldsTheNext(tester, 'GET /v1/me');
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await theAppSends(tester, 'GET /v1/me');
        await theSessionEndsElsewhere(tester);
        await iSee(tester, 'Not signed in');
        await theBackendReleases(tester, 'GET /v1/me');
        await iSee(tester, 'Not signed in');
        await iDontSee(tester, 'Cole Collector');
      },
      tags: ['T-0070-AC2'],
    );
    mcTestWidgets(
      '''The Appearance row asks the app to open the appearance settings''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheSettings(tester);
        await iTap(tester, 'Appearance');
        await theAppearanceSettingsWereOpenedTime(tester, 1);
        await iSee(tester, 'Appearance');
      },
      tags: ['T-0070-AC3'],
    );
    mcTestWidgets('''In German every string of the index is German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenTheSettings(tester);
      await iSeeTheTexts(
        tester,
        const bdd.DataTable([
          ['text'],
          ['Einstellungen'],
          ['Konto'],
          ['Angemeldet als Cole Collector'],
          ['Abmelden'],
          ['Darstellung'],
          ['System'],
          ['Info'],
          ['Build'],
          ['Seed des simulierten Backends'],
        ]),
      );
      await theSessionEndsElsewhere(tester);
      await iSeeTheTexts(
        tester,
        const bdd.DataTable([
          ['text'],
          ['Nicht angemeldet'],
          ['Anmelden'],
        ]),
      );
      await theThemeModeIsChangedElsewhereTo(tester, 'dark');
      await theRowReads(tester, 'appearance', 'Dunkel');
      await theThemeModeIsChangedElsewhereTo(tester, 'light');
      await theRowReads(tester, 'appearance', 'Hell');
    }, tags: ['T-0070-AC4']);
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows at <scale>x text (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await iScrollThroughTheSettings(tester);
        await nothingOverflows(tester);
        await theSessionEndsElsewhere(tester);
        await iScrollThroughTheSettings(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0070-AC4'],
    );
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows at <scale>x text (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheSettings(tester);
        await iScrollThroughTheSettings(tester);
        await nothingOverflows(tester);
        await theSessionEndsElsewhere(tester);
        await iScrollThroughTheSettings(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0070-AC4'],
    );
  });
}
