// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/teams_details_env.dart';

/// Usage: I open team {300014}
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor [tide-nav §3.1].
Future<void> iOpenTeam(WidgetTester tester, int id) async {
  await ensureTeamsContainer();
  await initFlow(tester, () => teamsTestHost(teamsDetailsFlowUnderTest(id)));
  await mcSettle(tester);
}
