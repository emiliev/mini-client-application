import 'package:flutter_test/flutter_test.dart';

import '../util/settings_privacy_env.dart';

/// Usage: the consent page was opened {0} time
///
/// The feature called the navigator's `openConsent` exactly [count] times.
Future<void> theConsentPageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openConsent'), count);
}
