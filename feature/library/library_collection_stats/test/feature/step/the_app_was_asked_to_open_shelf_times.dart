import 'package:flutter_test/flutter_test.dart';

import '../util/library_collection_stats_env.dart';

/// Usage: the app was asked to open shelf {470000} {1} times
///
/// `openShelf` was called exactly [count] times in all with that
/// shelf, and with no other shelf.
Future<void> theAppWasAskedToOpenShelfTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('shelf '));
  expect(calls, List.filled(count, 'shelf $id'), reason: 'shelves opened');
}
