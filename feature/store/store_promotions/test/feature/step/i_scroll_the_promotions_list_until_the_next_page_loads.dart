// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/store_promotions_env.dart';

/// Usage: I scroll the promotions list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more promotions than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollThePromotionsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = promotionsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(promotionsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (promotionsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before promotions after 100 drags');
}
