// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/store_orders_env.dart';

/// Usage: I don't see the purchase preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeThePurchasePreview(WidgetTester tester) async {
  expect(
    find.byKey(purchasePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(purchasesFlowState(tester).preview, isNull);
}
