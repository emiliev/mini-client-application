// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/series_progress_env.dart';

/// Usage: I open the reading progress
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor.
Future<void> iOpenTheReadingProgress(WidgetTester tester) async {
  await ensureSeriesProgressContainer();
  await initFlow(
    tester,
    () => seriesProgressTestHost(seriesProgressFlowUnderTest()),
  );
  await mcSettle(tester);
}
