import 'package:flutter_test/flutter_test.dart';

import '../util/settings_notifications_env.dart';

/// Usage: the events page was opened {0} time
///
/// The feature called the navigator's `openEvents` exactly [count] times.
Future<void> theEventsPageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openEvents'), count);
}
