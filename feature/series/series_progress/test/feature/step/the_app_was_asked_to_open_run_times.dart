import 'package:flutter_test/flutter_test.dart';

import '../util/series_progress_env.dart';

/// Usage: the app was asked to open run {420000} {1} times
///
/// `openRun` was called exactly [count] times in all with that
/// run, and with no other run.
Future<void> theAppWasAskedToOpenRunTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('run '));
  expect(calls, List.filled(count, 'run $id'), reason: 'runs opened');
}
