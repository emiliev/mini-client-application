// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/profile_overview_env.dart';

/// Usage: I open the my profile
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor.
Future<void> iOpenTheMyProfile(WidgetTester tester) async {
  await ensureProfileOverviewContainer();
  await initFlow(
    tester,
    () => profileOverviewTestHost(profileOverviewFlowUnderTest()),
  );
  await mcSettle(tester);
}
