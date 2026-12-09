// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/discovery_explore_env.dart';

/// Usage: I open the explore
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor.
Future<void> iOpenTheExplore(WidgetTester tester) async {
  await ensureDiscoveryExploreContainer();
  await initFlow(
    tester,
    () => discoveryExploreTestHost(discoveryExploreFlowUnderTest()),
  );
  await mcSettle(tester);
}
