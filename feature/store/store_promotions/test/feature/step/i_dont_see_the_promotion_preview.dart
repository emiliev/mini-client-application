// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/store_promotions_env.dart';

/// Usage: I don't see the promotion preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeThePromotionPreview(WidgetTester tester) async {
  expect(
    find.byKey(promotionPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(promotionsFlowState(tester).preview, isNull);
}
