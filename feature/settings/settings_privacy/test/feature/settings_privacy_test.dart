// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_privacy.dart';
import './step/the_consent_page_was_opened_time.dart';
import './step/the_deletion_page_was_opened_time.dart';
import './step/the_export_page_was_opened_time.dart';

void main() {
  group('''Privacy''', () {
    mcTestWidgets('''The index shows its title and its rows''', (tester) async {
      await iOpenThePrivacy(tester);
      await iSee(tester, 'Privacy');
      await iSee(tester, 'Analytics consent');
      await iSee(tester, 'Export my data');
      await iSee(tester, 'Delete my account');
    }, tags: ['MC-settings_privacy-01', 'smoke']);
    mcTestWidgets('''A tap on a row asks the app to open it once''', (
      tester,
    ) async {
      await iOpenThePrivacy(tester);
      await iTap(tester, 'Export my data');
      await theExportPageWasOpenedTime(tester, 1);
      await theConsentPageWasOpenedTime(tester, 0);
      await theDeletionPageWasOpenedTime(tester, 0);
    }, tags: ['MC-settings_privacy-02']);
    mcTestWidgets('''In German the rows come from the German strings''', (
      tester,
    ) async {
      await theDeviceLocaleIs(tester, 'de');
      await iOpenThePrivacy(tester);
      await iSee(tester, 'Datenschutz');
      await iSee(tester, 'Einwilligung zur Analyse');
    }, tags: ['MC-settings_privacy-03']);
  });
}
