// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_choose_the_density.dart';
import './step/i_open_the_accessibility.dart';
import './step/the_app_uses_the_density.dart';
import './step/the_app_was_asked_to_sign_in_time.dart';
import './step/the_density_is.dart';

void main() {
  group('''Accessibility''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theBackendServes(tester, 'identity.default');
    }

    mcTestWidgets(
      '''With the defaults, nothing is changed and nobody was asked to sign in''',
      (tester) async {
        await bddSetUp(tester);
        await iOpenTheAccessibility(tester);
        await iSee(tester, 'Accessibility');
        await theDensityIs(tester, 'Comfortable');
        await iSee(tester, 'Reduce motion');
        await theAppWasAskedToSignInTime(tester, 0);
      },
      tags: ['MC-settings_accessibility-01', 'smoke'],
    );
    mcTestWidgets('''A choice applies app-wide and the page shows it''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await iOpenTheAccessibility(tester);
      await iChooseTheDensity(tester, 'Compact');
      await theDensityIs(tester, 'Compact');
      await theAppUsesTheDensity(tester, 'compact');
    }, tags: ['MC-settings_accessibility-02']);
    mcTestWidgets('''In German the labels come from the German strings''', (
      tester,
    ) async {
      await bddSetUp(tester);
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheAccessibility(tester);
      await iSee(tester, 'Barrierefreiheit');
      await theDensityIs(tester, 'Großzügig');
    }, tags: ['MC-settings_accessibility-03']);
  });
}
