// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/discovery_home_env.dart';

/// Usage: I open the discover
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor.
Future<void> iOpenTheDiscover(WidgetTester tester) async {
  await ensureDiscoveryHomeContainer();
  await initFlow(
    tester,
    () => discoveryHomeTestHost(discoveryHomeFlowUnderTest()),
  );
  await mcSettle(tester);
}
