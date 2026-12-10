// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/environment/the_device_locale_is.dart';
import 'package:mc_test_steps/interaction/i_tap.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_notifications.dart';
import './step/the_events_page_was_opened_time.dart';
import './step/the_new_issues_page_was_opened_time.dart';
import './step/the_quiet_hours_page_was_opened_time.dart';

void main() {
  group('''Notifications''', () {
    mcTestWidgets('''The index shows its title and its rows''', (tester) async {
      await iOpenTheNotifications(tester);
      await iSee(tester, 'Notifications');
      await iSee(tester, 'New issues');
      await iSee(tester, 'Event news');
      await iSee(tester, 'Quiet hours');
    }, tags: ['MC-settings_notifications-01', 'smoke']);
    mcTestWidgets('''A tap on a row asks the app to open it once''', (
      tester,
    ) async {
      await iOpenTheNotifications(tester);
      await iTap(tester, 'Quiet hours');
      await theQuietHoursPageWasOpenedTime(tester, 1);
      await theNewIssuesPageWasOpenedTime(tester, 0);
      await theEventsPageWasOpenedTime(tester, 0);
    }, tags: ['MC-settings_notifications-02']);
    mcTestWidgets('''In German the rows come from the German strings''', (
      tester,
    ) async {
      await theDeviceLocaleIs(tester, 'de');
      await iOpenTheNotifications(tester);
      await iSee(tester, 'Benachrichtigungen');
      await iSee(tester, 'Neue Ausgaben');
    }, tags: ['MC-settings_notifications-03']);
  });
}
