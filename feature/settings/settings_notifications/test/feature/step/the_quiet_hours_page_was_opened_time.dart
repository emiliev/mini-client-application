import 'package:flutter_test/flutter_test.dart';

import '../util/settings_notifications_env.dart';

/// Usage: the quiet hours page was opened {1} time
///
/// The feature called the navigator's `openQuietHours` exactly [count] times.
Future<void> theQuietHoursPageWasOpenedTime(
  WidgetTester tester,
  int count,
) async {
  expect(requestsOf('openQuietHours'), count);
}
