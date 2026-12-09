// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/assertions/i_see.dart';
import 'package:mc_test_steps/backend/the_backend_serves.dart';
import 'package:mc_test_utils/session.dart';

import './step/i_open_the_alerts_list.dart';

void main() {
  group('''No alerts''', () {
    mcTestWidgets('''An empty list says so''', (tester) async {
      await theBackendServes(tester, 'identity.alerts_empty');
      await iOpenTheAlertsList(tester);
      await iSee(tester, 'No alerts yet');
    }, tags: ['MC-notifications_inbox-07']);
  });
}
