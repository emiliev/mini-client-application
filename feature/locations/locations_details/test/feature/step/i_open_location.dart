// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/locations_details_env.dart';

/// Usage: I open location {310026}
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor [tide-nav §3.1].
Future<void> iOpenLocation(WidgetTester tester, int id) async {
  await ensureLocationsContainer();
  await initFlow(
    tester,
    () => locationsTestHost(locationsDetailsFlowUnderTest(id)),
  );
  await mcSettle(tester);
}
