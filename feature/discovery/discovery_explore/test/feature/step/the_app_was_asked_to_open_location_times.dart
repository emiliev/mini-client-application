import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_explore_env.dart';

/// Usage: the app was asked to open location {310000} {1} times
///
/// `openLocation` was called exactly [count] times in all with that
/// location, and with no other location.
Future<void> theAppWasAskedToOpenLocationTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('location '));
  expect(calls, List.filled(count, 'location $id'), reason: 'locations opened');
}
