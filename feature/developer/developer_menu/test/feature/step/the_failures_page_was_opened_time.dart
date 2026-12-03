import 'package:flutter_test/flutter_test.dart';

import '../util/developer_menu_env.dart';

/// Usage: the failures page was opened {0} time
///
/// The feature called the navigator's `openFailures` exactly [count] times.
Future<void> theFailuresPageWasOpenedTime(
  WidgetTester tester,
  int count,
) async {
  expect(requestsOf('openFailures'), count);
}
