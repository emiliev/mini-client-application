import 'package:flutter_test/flutter_test.dart';

import '../util/library_collection_stats_env.dart';

/// Usage: the app was asked to open volume {480000} {1} times
///
/// `openVolume` was called exactly [count] times in all with that
/// volume, and with no other volume.
Future<void> theAppWasAskedToOpenVolumeTimes(
  WidgetTester tester,
  int id,
  int count,
) async {
  final calls = navigatorCalls().where((c) => c.startsWith('volume '));
  expect(calls, List.filled(count, 'volume $id'), reason: 'volumes opened');
}
