import 'package:flutter_test/flutter_test.dart';

import '../util/settings_notifications_env.dart';

/// Usage: the new issues page was opened {0} time
///
/// The feature called the navigator's `openNewIssues` exactly [count] times.
Future<void> theNewIssuesPageWasOpenedTime(
  WidgetTester tester,
  int count,
) async {
  expect(requestsOf('openNewIssues'), count);
}
