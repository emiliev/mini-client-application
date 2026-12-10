// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/discovery_recommendations_env.dart';

/// Usage: I open the runs list
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor [tide-nav §3.1].
Future<void> iOpenTheRunsList(WidgetTester tester) async {
  await initFlow(
    tester,
    () => runsTestHost(discoveryRecommendationsFlowUnderTest()),
  );
  await mcSettle(tester);
}
