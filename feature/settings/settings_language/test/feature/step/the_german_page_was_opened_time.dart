import 'package:flutter_test/flutter_test.dart';

import '../util/settings_language_env.dart';

/// Usage: the german page was opened {1} time
///
/// The feature called the navigator's `openGerman` exactly [count] times.
Future<void> theGermanPageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openGerman'), count);
}
