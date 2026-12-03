// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_reading_lists_env.dart';

/// Usage: I don't see the shelf preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheShelfPreview(WidgetTester tester) async {
  expect(
    find.byKey(shelfPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(shelvesFlowState(tester).preview, isNull);
}
