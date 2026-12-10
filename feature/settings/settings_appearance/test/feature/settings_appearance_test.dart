// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/analytics/the_analytics_event_was_tracked_with.dart';
import 'package:mc_test_steps/analytics/the_screens_tracked_are.dart';
import 'package:mc_test_steps/assertions/i_dont_see.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_received_requests_for.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;
import 'package:mc_test_steps/environment/i_am_signed_in_as.dart';
import 'package:mc_test_steps/environment/the_app_can_no_longer_write_to_storage.dart';
import 'package:mc_test_steps/interaction/i_cancel_the_dialog.dart';
import 'package:mc_test_steps/interaction/i_confirm_the_dialog.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_steps/interaction/i_tap_twice_in_quick_succession.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_choose_the_density.dart';
import './step/i_choose_the_theme_mode.dart';
import './step/i_go_back.dart';
import './step/i_open_the_appearance_settings.dart';
import './step/i_switch_reduce_motion.dart';
import './step/reduce_motion_is.dart';
import './step/the_account_of_holds.dart';
import './step/the_app_uses_with_reduce_motion.dart';
import './step/the_density_is.dart';
import './step/the_device_keeps_with_reduce_motion.dart';
import './step/the_explainer_is_open.dart';
import './step/the_preferences_writes_were.dart';
import './step/the_settings_changes_tracked_are.dart';
import './step/the_sync_status_reads.dart';
import './step/the_theme_mode_is.dart';

void main() {
  group('''Appearance settings''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''With the defaults, Appearance shows System, Comfortable and Reduce motion off''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await theThemeModeIs(tester, 'System');
        await theDensityIs(tester, 'Comfortable');
        await reduceMotionIs(tester, 'off');
        await theSyncStatusReads(tester, 'Saved on this device.');
        await iSee(tester, 'Sync across devices');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'GET /v1/me/preferences',
        );
      },
      tags: ['T-0063-AC1', 'smoke'],
    );
    mcTestWidgets(
      '''Signed in as the collector, Appearance shows Dark, the account's seed''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await theThemeModeIs(tester, 'Dark');
        await theDensityIs(tester, 'Comfortable');
        await theAppUsesWithReduceMotion(tester, 'dark', 'comfortable', 'off');
        await theSyncStatusReads(tester, 'Synced with your account.');
        await iDontSee(tester, 'Sync across devices');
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
      tags: ['T-0063-AC1'],
    );
    mcTestWidgets(
      '''Signed out, a choice applies app-wide at once and is kept on the device''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Dark');
        await iChooseTheDensity(tester, 'Compact');
        await iSwitchReduceMotion(tester, 'on');
        await theThemeModeIs(tester, 'Dark');
        await theDensityIs(tester, 'Compact');
        await reduceMotionIs(tester, 'on');
        await theAppUsesWithReduceMotion(tester, 'dark', 'compact', 'on');
        await theDeviceKeepsWithReduceMotion(tester, 'dark', 'compact', 'on');
        await theBackendReceivedRequestsFor(tester, 0, '* /v1/me/preferences');
      },
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets(
      '''Signed in, a choice goes to the account with its version and only its own setting''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Light');
        await theAppUsesWithReduceMotion(tester, 'light', 'comfortable', 'off');
        await theSyncStatusReads(tester, 'Synced with your account.');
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
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets(
      '''Choosing the value already chosen saves, sends and tracks nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Dark');
        await iChooseTheDensity(tester, 'Comfortable');
        await theBackendReceivedRequestsFor(
          tester,
          0,
          'PATCH /v1/me/preferences',
        );
        await theSettingsChangesTrackedAre(tester, '');
      },
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets(
      '''Each change is tracked once with its setting and value''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheThemeMode(tester, 'Dark');
        await iChooseTheDensity(tester, 'Compact');
        await iSwitchReduceMotion(tester, 'on');
        await iSwitchReduceMotion(tester, 'off');
        await theSettingsChangesTrackedAre(
          tester,
          'theme_mode=dark, density=compact, reduce_motion=true, reduce_motion=false',
        );
        await theAnalyticsEventWasTrackedWith(
          tester,
          'settings_changed',
          const bdd.DataTable([
            ['key', 'json'],
            ['setting', '"theme_mode"'],
            ['value', '"dark"'],
          ]),
        );
      },
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets(
      '''A double tap on Reduce motion switches it on once and tracks it once''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTapTwiceInQuickSuccession(tester, 'Reduce motion');
        await reduceMotionIs(tester, 'on');
        await theSettingsChangesTrackedAre(tester, 'reduce_motion=true');
      },
      tags: ['T-0063-AC6'],
    );
    mcTestWidgets(
      '''The explainer opens in the flow, and Back returns to the settings''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTap(tester, 'About themes');
        await theExplainerIsOpen(tester);
        await iSee(
          tester,
          'Compact fits more on the screen by tightening the spacing.',
        );
        await iGoBack(tester);
        await theThemeModeIs(tester, 'System');
        await theScreensTrackedAre(
          tester,
          'settings_appearance, settings_appearance_about, settings_appearance',
        );
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets('''Reset asks first, and Cancel changes nothing''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAppearanceSettings(tester);
      await iChooseTheThemeMode(tester, 'Dark');
      await iChooseTheDensity(tester, 'Compact');
      await iTap(tester, 'Reset to defaults');
      await iSee(tester, 'Reset the appearance?');
      await iCancelTheDialog(tester);
      await theThemeModeIs(tester, 'Dark');
      await theDensityIs(tester, 'Compact');
      await theSettingsChangesTrackedAre(
        tester,
        'theme_mode=dark, density=compact',
      );
    }, tags: ['T-0063-AC3']);
    mcTestWidgets(
      '''Confirming the reset restores the defaults and syncs them''',
      (tester) async {
        await bddSetUp(tester);
        await iAmSignedInAs(tester, 'collector@mini-client.test');
        await iOpenTheAppearanceSettings(tester);
        await iChooseTheDensity(tester, 'Compact');
        await iSwitchReduceMotion(tester, 'on');
        await iTap(tester, 'Reset to defaults');
        await iConfirmTheDialog(tester);
        await theThemeModeIs(tester, 'System');
        await theDensityIs(tester, 'Comfortable');
        await reduceMotionIs(tester, 'off');
        await theAppUsesWithReduceMotion(
          tester,
          'system',
          'comfortable',
          'off',
        );
        await theSettingsChangesTrackedAre(
          tester,
          'density=compact, reduce_motion=true, reset=defaults',
        );
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'themeMode',
          '"system"',
        );
        await theAccountOfHolds(
          tester,
          'collector@mini-client.test',
          'reduceMotion',
          'false',
        );
        await theSyncStatusReads(tester, 'Synced with your account.');
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets(
      '''Confirming the reset when everything is already the default does nothing''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await iTap(tester, 'Reset to defaults');
        await iConfirmTheDialog(tester);
        await theThemeModeIs(tester, 'System');
        await theSettingsChangesTrackedAre(tester, '');
      },
      tags: ['T-0063-AC3'],
    );
    mcTestWidgets(
      '''The device cannot save: the controls stay, every change still applies, a banner says so, and Retry tries again''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAppearanceSettings(tester);
        await theAppCanNoLongerWriteToStorage(tester);
        await iChooseTheThemeMode(tester, 'Dark');
        await theAppUsesWithReduceMotion(tester, 'dark', 'comfortable', 'off');
        await iSee(tester, 'Not saved');
        await iSee(
          tester,
          'Your choice applies now, but this device could not save it.',
        );
        await iChooseTheThemeMode(tester, 'Light');
        await theThemeModeIs(tester, 'Light');
        await theAppUsesWithReduceMotion(tester, 'light', 'comfortable', 'off');
        await iSwitchReduceMotion(tester, 'on');
        await reduceMotionIs(tester, 'on');
        await iSee(tester, 'Not saved');
        await iTap(tester, 'Retry');
        await iSee(tester, 'Not saved');
        await theThemeModeIs(tester, 'Light');
      },
      tags: ['T-0063-AC6'],
    );
  });
}
