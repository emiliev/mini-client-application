// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/errors_were_reported.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/assertions/i_see_the_texts.dart';
import 'package:mc_test_steps/assertions/no_error_was_reported.dart';
import 'package:mc_test_steps/assertions/nothing_overflows.dart';
import 'package:mc_test_steps/assertions/the_session_belongs_to.dart';
import 'package:mc_test_steps/backend/the_app_sends.dart';
import 'package:mc_test_steps/backend/the_backend_holds_the_next.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_recovers.dart';
import 'package:mc_test_steps/backend/the_backend_releases.dart';
import 'package:mc_test_steps/backend/the_backend_runs_the_scenario.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/signs_in_just_before_the_app_sends.dart';
import 'package:mc_test_steps/environment/the_app_finishes_writing_to_storage.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/environment/the_pseudolocale_is_active.dart';
import 'package:mc_test_steps/environment/the_text_scale_is.dart';
import 'package:mc_test_steps/interaction/i_cancel_the_dialog.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/another_device_of_sets.dart';
import './step/i_choose_the_theme_mode.dart';
import './step/i_open_the_appearance_settings.dart';
import './step/i_scroll_through_the_settings.dart';
import './step/i_switch_reduce_motion.dart';
import './step/reduce_motion_is.dart';
import './step/signing_in_fails.dart';
import './step/signing_in_is_cancelled.dart';
import './step/signing_in_succeeds_as.dart';
import './step/signs_in_elsewhere.dart';
import './step/the_account_of_holds.dart';
import './step/the_app_uses_with_reduce_motion.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_app_was_asked_to_sign_in_times.dart';
import './step/the_density_is.dart';
import './step/the_explainer_is_open.dart';
import './step/the_preferences_writes_were.dart';
import './step/the_session_ends_elsewhere.dart';
import './step/the_sync_status_reads.dart';
import './step/the_theme_mode_is.dart';

void main() {
  group('''The appearance follows the account''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''Signed out, Sync across devices waits for sign-in, then the account's values show''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTap(tester, 'Sync across devices');
        await theAppWasAskedToSignInTime(tester, 1);
        await theSyncStatusReads(tester, 'Waiting for you to sign in.');
        await signingInSucceedsAs(tester, 'collector@mini-client.test');
        await theThemeModeIs(tester, 'Dark');
        await theSyncStatusReads(tester, 'Synced with your account.');
        await theBackendReceivedRequestsFor(
          tester,
          1,
          'GET /v1/me/preferences',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PATCH /v1/me/preferences',
        );
      },
      tags: ['T-0063-AC3', 'smoke'],
    );
    mcTestWidgets(
      '''A choice made signed out goes to the account that signs in, over its value''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Light');
        await iTap(tester, 'Sync across devices');
        await signingInSucceedsAs(tester, 'collector@mini-client.test');
        await theThemeModeIs(tester, 'Light');
        await thePreferencesWritesWere(
          tester,
          '[{"ifVersion": 0, "themeMode": "light"}]',
        );
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'themeMode',
          '"light"',
        );
        await theSyncStatusReads(tester, 'Synced with your account.');
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets(
      '''Backing out of sign-in keeps the choice on the device and sends nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTap(tester, 'Sync across devices');
        await signingInIsCancelled(tester);
        await theSyncStatusReads(tester, 'Saved on this device.');
        await iSee(tester, 'Sync across devices');
        await theAppWasAskedToSignInTime(tester, 1);
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me/preferences');
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets(
      '''Signing in fails: the error is reported, and Sync across devices can be tapped again (review round)''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTap(tester, 'Sync across devices');
        await signingInFails(tester);
        await theSyncStatusReads(tester, 'Saved on this device.');
        await errorsWereReported(tester, 1);
        await iTap(tester, 'Sync across devices');
        await theAppWasAskedToSignInTimes(tester, 2);
        await theSyncStatusReads(tester, 'Waiting for you to sign in.');
        await signingInIsCancelled(tester);
        await theSyncStatusReads(tester, 'Saved on this device.');
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets(
      '''A double tap on Sync across devices asks to sign in once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTapTwiceInQuickSuccession(tester, 'Sync across devices');
        await theAppWasAskedToSignInTime(tester, 1);
        await signingInIsCancelled(tester);
        await iSee(tester, 'Sync across devices');
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets(
      '''The account preferences fail: the device's values show, the status says offline, a change still applies, and Retry syncs''',
      (tester) async {
        await bddSetUp(tester);
        await theBackendRunsTheScenario(tester, 'identity.preferences_error');
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await theThemeModeIs(tester, 'System');
        await theSyncStatusReads(
          tester,
          'Not synced. Your choice is kept on this device.',
        );
        await iChooseTheThemeMode(tester, 'Light');
        await theThemeModeIs(tester, 'Light');
        await theAppUsesWithReduceMotion(tester, 'light', 'comfortable', 'off');
        await theSyncStatusReads(
          tester,
          'Not synced. Your choice is kept on this device.',
        );
        await theBackendReceivedRequestsFor(
          tester,
          6,
          'GET /v1/me/preferences',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PATCH /v1/me/preferences',
        );
        await theBackendRecovers(tester);
        await iTap(tester, 'Retry');
        await theSyncStatusReads(tester, 'Synced with your account.');
        await theThemeModeIs(tester, 'Light');
        await theBackendReceivedRequestsFor(
          tester,
          7,
          'GET /v1/me/preferences',
        );
        await thePreferencesWritesWere(
          tester,
          '[{"ifVersion": 0, "themeMode": "light"}]',
        );
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'themeMode',
          '"light"',
        );
      },
      tags: ['T-0063-AC2', 'smoke'],
    );
    mcTestWidgets(
      '''A version conflict re-applies the change on the new version, with exactly 2 PATCHes, and ends synced''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await theBackendRunsTheScenario(
          tester,
          'identity.preferences_conflict',
        );
        await iSwitchReduceMotion(tester, 'on');
        await theBackendReceivedRequestsFor(
          tester,
          2,
          'PATCH /v1/me/preferences',
        );
        await thePreferencesWritesWere(
          tester,
          '[{"ifVersion": 0, "reduceMotion": true}, {"ifVersion": 0, "reduceMotion": true}]',
        );
        await theSyncStatusReads(tester, 'Synced with your account.');
        await theThemeModeIs(tester, 'Dark');
        await reduceMotionIs(tester, 'on');
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'reduceMotion',
          'true',
        );
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'version',
          '1',
        );
      },
      tags: ['T-0063-AC2'],
    );
    mcTestWidgets(
      '''Another device changed another setting: it is kept, the change goes on top, and the status says so''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await anotherDeviceOfSets(
          tester,
          'collector@mini-client.test',
          'density',
          '"compact"',
        );
        await iChooseTheThemeMode(tester, 'Light');
        await thePreferencesWritesWere(
          tester,
          '[{"ifVersion": 0, "themeMode": "light"}, {"ifVersion": 1, "themeMode": "light"}]',
        );
        await theThemeModeIs(tester, 'Light');
        await theDensityIs(tester, 'Compact');
        await theSyncStatusReads(
          tester,
          'Synced. A change from another device was kept too.',
        );
      },
      tags: ['T-0063-AC2'],
    );
    mcTestWidgets(
      '''Another user signs in right before the change is sent: it never leaves, and that user's values show''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await signsInJustBeforeTheAppSends(
          tester,
          'reader@mini-client.test',
          'PATCH /v1/me/preferences',
        );
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Light');
        await theAppFinishesWritingToStorage(tester);
        await theSessionBelongsTo(tester, 'reader@mini-client.test');
        await theThemeModeIs(tester, 'System');
        await theAppUsesWithReduceMotion(
          tester,
          'system',
          'comfortable',
          'off',
        );
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PATCH /v1/me/preferences',
        );
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'themeMode',
          '"dark"',
        );
        await theAccountOfHolds(
          tester,
          'reader@mini-client.test',
          'version',
          '0',
        );
        await noErrorWasReported(tester);
      },
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets(
      '''Another user signs in while the change is on its way: its late answer changes nothing, and that user's values show''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await theBackendHoldsTheNext(tester, 'PATCH /v1/me/preferences');
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Light');
        await theAppSends(tester, 'PATCH /v1/me/preferences');
        await signsInElsewhere(tester, 'reader@mini-client.test');
        await theThemeModeIs(tester, 'System');
        await theBackendReleases(tester, 'PATCH /v1/me/preferences');
        await theThemeModeIs(tester, 'System');
        await theAppUsesWithReduceMotion(
          tester,
          'system',
          'comfortable',
          'off',
        );
        await theSyncStatusReads(tester, 'Synced with your account.');
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'themeMode',
          '"light"',
        );
        await theAccountOfHolds(
          tester,
          'reader@mini-client.test',
          'version',
          '0',
        );
        await noErrorWasReported(tester);
      },
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets('''Signing out keeps the last values on this device''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iAmSignedInAs(tester, 'collector@mini-client.test');
      await iOpenTheAppearanceSettings(tester);
      await theSessionEndsElsewhere(tester);
      await theThemeModeIs(tester, 'Dark');
      await theSyncStatusReads(tester, 'Saved on this device.');
      await iSee(tester, 'Sync across devices');
    }, tags: ['T-0063-AC6']);
    mcTestWidgets('''In German every string of both pages is German''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheAppearanceSettings(tester);
      await iSeeTheTexts(
        tester,
        const bdd.DataTable([
          ['text'],
          ['Darstellung'],
          ['Design'],
          ['System'],
          ['Hell'],
          ['Dunkel'],
          ['Dichte'],
          ['Komfortabel'],
          ['Kompakt'],
          ['Bewegung reduzieren'],
          ['Schaltet die Animationen der App aus.'],
          ['Auf diesem Gerät gespeichert.'],
          ['Auf allen Geräten synchronisieren'],
          ['Über Designs'],
          ['Auf Standard zurücksetzen'],
        ]),
      );
      await iTap(tester, 'Auf Standard zurücksetzen');
      await iSee(tester, 'Darstellung zurücksetzen?');
      await iSee(tester, 'Zurücksetzen');
      await iCancelTheDialog(tester);
      await iTap(tester, 'Über Designs');
      await iSee(
        tester,
        'Kompakt zeigt mehr auf dem Bildschirm, mit engeren Abständen.',
      );
    }, tags: ['T-0063-AC4']);
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows at <scale>x text (1)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 1);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await iScrollThroughTheSettings(tester);
        await nothingOverflows(tester);
        await iTap(tester, '[Àƀóúţ ţĥéɱéš ~~~~]');
        await theExplainerIsOpen(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0063-AC4'],
    );
    mcTestWidgets(
      '''In the pseudo-locale nothing overflows at <scale>x text (2)''',
      (tester) async {
        await bddSetUp(tester);
        await thePseudolocaleIsActive(tester);
        await theTextScaleIs(tester, 2);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await iScrollThroughTheSettings(tester);
        await nothingOverflows(tester);
        await iTap(tester, '[Àƀóúţ ţĥéɱéš ~~~~]');
        await theExplainerIsOpen(tester);
        await nothingOverflows(tester);
      },
      tags: ['T-0063-AC4'],
    );
  });
}
