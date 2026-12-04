// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/discovery_recommendations_env.dart';

/// Usage: I don't see the run preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheRunPreview(WidgetTester tester) async {
  expect(
    find.byKey(runPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(runsFlowState(tester).preview, isNull);
}
