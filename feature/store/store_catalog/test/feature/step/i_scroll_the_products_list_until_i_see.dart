// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/store_catalog_env.dart';

/// Usage: I scroll the products list until I see {'Omnibus Art Print'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the products list keeps its scroll position`.
Future<void> iScrollTheProductsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: productsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(productsScrollPosition(tester).pixels);
}
