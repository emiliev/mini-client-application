// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';

import '../util/creators_bibliography_env.dart';

/// Usage: I open the issues list
///
/// Enters the feature the way the app does: through its flow (barrel only),
/// with the navigator passed in the constructor [tide-nav §3.1].
Future<void> iOpenTheIssuesList(WidgetTester tester) async {
  await initFlow(
    tester,
    () => issuesTestHost(creatorsBibliographyFlowUnderTest()),
  );
  await mcSettle(tester);
}
