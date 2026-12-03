// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/teams_list_env.dart';

/// Usage: I don't see the team preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheTeamPreview(WidgetTester tester) async {
  expect(
    find.byKey(teamPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(teamsFlowState(tester).preview, isNull);
}
