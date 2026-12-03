import 'package:flutter_test/flutter_test.dart';

import '../util/series_progress_env.dart';

/// Usage: the app was asked to open issue {390000} {1} times
///
/// `openIssue` was called exactly [count] times in all with that
/// issue, and with no other issue.
Future<void> theAppWasAskedToOpenIssueTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('issue '));
  expect(calls, List.filled(count, 'issue $id'), reason: 'issues opened');
}
