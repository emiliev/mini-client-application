// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/store_catalog_env.dart';

/// Usage: I don't see the product preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheProductPreview(WidgetTester tester) async {
  expect(
    find.byKey(productPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(productsFlowState(tester).preview, isNull);
}
