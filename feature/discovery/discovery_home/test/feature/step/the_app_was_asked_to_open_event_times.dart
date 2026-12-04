import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_home_env.dart';

/// Usage: the app was asked to open event {340000} {1} times
///
/// `openEvent` was called exactly [count] times in all with that
/// event, and with no other event.
Future<void> theAppWasAskedToOpenEventTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('event '));
  expect(calls, List.filled(count, 'event $id'), reason: 'events opened');
}
