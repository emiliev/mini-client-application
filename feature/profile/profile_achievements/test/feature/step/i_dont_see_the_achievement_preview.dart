// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/profile_achievements_env.dart';

/// Usage: I don't see the achievement preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheAchievementPreview(WidgetTester tester) async {
  expect(
    find.byKey(achievementPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(achievementsFlowState(tester).preview, isNull);
}
