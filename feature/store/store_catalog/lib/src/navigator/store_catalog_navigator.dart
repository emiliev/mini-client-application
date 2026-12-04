// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:store_catalog/src/domain/model/product_id.dart';

/// What store_catalog needs from outside.
abstract interface class StoreCatalogNavigator {
  /// Leaves the feature: open product.
  void openProduct(ProductId id);
}
