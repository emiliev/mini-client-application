// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_feature_flags.dart';
import './step/the_overrides_page_was_opened_time.dart';
import './step/the_remote_page_was_opened_time.dart';

void main() {
  group('''Feature flags''', () {
    mcTestWidgets('''The index shows its title and its rows''', (tester) async {
      await iOpenTheFeatureFlags(tester);
      await iSee(tester, 'Feature flags');
      await iSee(tester, 'Remote flags');
      await iSee(tester, 'Local overrides');
    }, tags: ['MC-developer_feature_flags-01', 'smoke']);
    mcTestWidgets('''A tap on a row asks the app to open it once''', (
      tester,
    ) async {
      await iOpenTheFeatureFlags(tester);
      await iTap(tester, 'Local overrides');
      await theOverridesPageWasOpenedTime(tester, 1);
      await theRemotePageWasOpenedTime(tester, 0);
    }, tags: ['MC-developer_feature_flags-02']);
    mcTestWidgets('''In German the rows come from the German strings''', (
      tester,
    ) async {
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheFeatureFlags(tester);
      await iSee(tester, 'Feature-Flags');
      await iSee(tester, 'Entfernte Flags');
    }, tags: ['MC-developer_feature_flags-03']);
  });
}
