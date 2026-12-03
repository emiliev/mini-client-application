import 'package:flutter_test/flutter_test.dart';

import '../util/developer_menu_env.dart';

/// Usage: the latency page was opened {0} time
///
/// The feature called the navigator's `openLatency` exactly [count] times.
Future<void> theLatencyPageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openLatency'), count);
}
