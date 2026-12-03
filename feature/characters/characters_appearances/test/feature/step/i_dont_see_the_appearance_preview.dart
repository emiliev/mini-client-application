// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/characters_appearances_env.dart';

/// Usage: I don't see the appearance preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheAppearancePreview(WidgetTester tester) async {
  expect(
    find.byKey(appearancePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(appearancesFlowState(tester).preview, isNull);
}
