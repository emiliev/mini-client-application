import 'package:flutter_test/flutter_test.dart';

import '../util/insights_reading_stats_env.dart';

/// Usage: the app was asked to open download {500000} {1} times
///
/// `openDownload` was called exactly [count] times in all with that
/// download, and with no other download.
Future<void> theAppWasAskedToOpenDownloadTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('download '));
  expect(calls, List.filled(count, 'download $id'), reason: 'downloads opened');
}
