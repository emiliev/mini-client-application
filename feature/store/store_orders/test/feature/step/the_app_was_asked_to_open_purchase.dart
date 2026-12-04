// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:store_orders/store_orders.dart';

import '../util/store_orders_env.dart';

/// Usage: the app was asked to open purchase {'Birthday bundle'}
///
/// The navigator contract: `openPurchase` with [reference]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenPurchase(
  WidgetTester tester,
  String reference,
) async {
  final navigator = purchasesNavigator();
  final id = PurchaseId(purchaseReferenced(reference).id);
  verify(() => navigator.openPurchase(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
