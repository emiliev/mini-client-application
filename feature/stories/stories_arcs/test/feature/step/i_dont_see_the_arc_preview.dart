// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/stories_arcs_env.dart';

/// Usage: I don't see the arc preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheArcPreview(WidgetTester tester) async {
  expect(
    find.byKey(arcPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(arcsFlowState(tester).preview, isNull);
}
