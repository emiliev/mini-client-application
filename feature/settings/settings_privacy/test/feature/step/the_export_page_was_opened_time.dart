import 'package:flutter_test/flutter_test.dart';

import '../util/settings_privacy_env.dart';

/// Usage: the export page was opened {1} time
///
/// The feature called the navigator's `openExport` exactly [count] times.
Future<void> theExportPageWasOpenedTime(WidgetTester tester, int count) async {
  expect(requestsOf('openExport'), count);
}
