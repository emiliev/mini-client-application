// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_developer_menu.dart';
import './step/the_failures_page_was_opened_time.dart';
import './step/the_latency_page_was_opened_time.dart';
import './step/the_scenarios_page_was_opened_time.dart';

void main() {
  group('''Developer menu''', () {
    mcTestWidgets('''The index shows its title and its rows''', (tester) async {
      await iOpenTheDeveloperMenu(tester);
      await iSee(tester, 'Developer menu');
      await iSee(tester, 'Backend latency');
      await iSee(tester, 'Injected failures');
      await iSee(tester, 'Scenarios');
    }, tags: ['MC-developer_menu-01', 'smoke']);
    mcTestWidgets('''A tap on a row asks the app to open it once''', (
      tester,
    ) async {
      await iOpenTheDeveloperMenu(tester);
      await iTap(tester, 'Scenarios');
      await theScenariosPageWasOpenedTime(tester, 1);
      await theLatencyPageWasOpenedTime(tester, 0);
      await theFailuresPageWasOpenedTime(tester, 0);
    }, tags: ['MC-developer_menu-02']);
    mcTestWidgets('''In German the rows come from the German strings''', (
      tester,
    ) async {
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheDeveloperMenu(tester);
      await iSee(tester, 'Entwicklermenü');
      await iSee(tester, 'Backend-Latenz');
    }, tags: ['MC-developer_menu-03']);
  });
}
