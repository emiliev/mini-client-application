// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/store_promotions_env.dart';

/// Usage: I scroll the promotions list until I see {'Midnight Markdown'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the promotions list keeps its scroll position`.
Future<void> iScrollThePromotionsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: promotionsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(promotionsScrollPosition(tester).pixels);
}
