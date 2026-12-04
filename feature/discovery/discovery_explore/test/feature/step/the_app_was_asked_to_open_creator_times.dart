import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_explore_env.dart';

/// Usage: the app was asked to open creator {320000} {1} times
///
/// `openCreator` was called exactly [count] times in all with that
/// creator, and with no other creator.
Future<void> theAppWasAskedToOpenCreatorTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('creator '));
  expect(calls, List.filled(count, 'creator $id'), reason: 'creators opened');
}
