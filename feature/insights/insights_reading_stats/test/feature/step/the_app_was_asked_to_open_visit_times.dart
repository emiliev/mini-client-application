import 'package:flutter_test/flutter_test.dart';

import '../util/insights_reading_stats_env.dart';

/// Usage: the app was asked to open visit {490000} {1} times
///
/// `openVisit` was called exactly [count] times in all with that
/// visit, and with no other visit.
Future<void> theAppWasAskedToOpenVisitTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('visit '));
  expect(calls, List.filled(count, 'visit $id'), reason: 'visits opened');
}
