// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/store_catalog_env.dart';

/// Usage: the products list shows {40} products
///
/// The grid's item count: every loaded product, on screen or not.
Future<void> theProductsListShowsProducts(
  WidgetTester tester,
  int count,
) async => expect(productsShown(tester), count);
