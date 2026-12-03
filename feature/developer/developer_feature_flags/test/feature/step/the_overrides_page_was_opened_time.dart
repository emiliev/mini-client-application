import 'package:flutter_test/flutter_test.dart';

import '../util/developer_feature_flags_env.dart';

/// Usage: the overrides page was opened {1} time
///
/// The feature called the navigator's `openOverrides` exactly [count] times.
Future<void> theOverridesPageWasOpenedTime(
  WidgetTester tester,
  int count,
) async {
  expect(requestsOf('openOverrides'), count);
}
