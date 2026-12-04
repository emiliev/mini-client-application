// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:store_orders/src/domain/model/purchase_id.dart';

/// What store_orders needs from outside.
abstract interface class StoreOrdersNavigator {
  /// Leaves the feature: open purchase.
  void openPurchase(PurchaseId id);
}
