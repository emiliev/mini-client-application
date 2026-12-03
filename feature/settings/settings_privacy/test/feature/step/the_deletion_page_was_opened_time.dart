import 'package:flutter_test/flutter_test.dart';

import '../util/settings_privacy_env.dart';

/// Usage: the deletion page was opened {0} time
///
/// The feature called the navigator's `openDeletion` exactly [count] times.
Future<void> theDeletionPageWasOpenedTime(
  WidgetTester tester,
  int count,
) async {
  expect(requestsOf('openDeletion'), count);
}
