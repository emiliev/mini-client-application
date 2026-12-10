// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:store_product_details/store_product_details.dart';

import '../util/store_product_details_env.dart';

/// Usage: I open product {540018} on two pages
///
/// Two flows of the same product, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenProductOnTwoPages(WidgetTester tester, int id) async {
  await ensureProductsContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: productPageKey(n),
      child: StoreProductDetailsFlow(
        navigator: productsNavigator(),
        productId: ProductId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => productsTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
