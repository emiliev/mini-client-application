// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_leaderboard_env.dart';

/// Usage: I don't see the leader preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheLeaderPreview(WidgetTester tester) async {
  expect(
    find.byKey(leaderPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(leadersFlowState(tester).preview, isNull);
}
