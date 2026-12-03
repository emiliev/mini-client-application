// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/locations_list_env.dart';

/// Usage: I don't see the location preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheLocationPreview(WidgetTester tester) async {
  expect(
    find.byKey(locationPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(locationsFlowState(tester).preview, isNull);
}
