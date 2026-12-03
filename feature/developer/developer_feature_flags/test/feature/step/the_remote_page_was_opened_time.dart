import 'package:flutter_test/flutter_test.dart';

import '../util/developer_feature_flags_env.dart';

/// Usage: the remote page was opened {0} time
///
/// The feature called the navigator's `openRemote` exactly [count] times.
Future<void> theRemotePageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openRemote'), count);
}
