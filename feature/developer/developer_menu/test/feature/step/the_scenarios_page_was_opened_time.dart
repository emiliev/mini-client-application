import 'package:flutter_test/flutter_test.dart';

import '../util/developer_menu_env.dart';

/// Usage: the scenarios page was opened {1} time
///
/// The feature called the navigator's `openScenarios` exactly [count] times.
Future<void> theScenariosPageWasOpenedTime(
  WidgetTester tester,
  int count,
) async {
  expect(requestsOf('openScenarios'), count);
}
