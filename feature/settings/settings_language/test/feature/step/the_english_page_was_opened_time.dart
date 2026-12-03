import 'package:flutter_test/flutter_test.dart';

import '../util/settings_language_env.dart';

/// Usage: the english page was opened {0} time
///
/// The feature called the navigator's `openEnglish` exactly [count] times.
Future<void> theEnglishPageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openEnglish'), count);
}
