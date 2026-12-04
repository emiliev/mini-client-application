// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/store_orders_env.dart';

/// Usage: the purchases list shows {48} purchases
///
/// The grid's item count: every loaded purchase, on screen or not.
Future<void> thePurchasesListShowsPurchases(
  WidgetTester tester,
  int count,
) async => expect(purchasesShown(tester), count);
