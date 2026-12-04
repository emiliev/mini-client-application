// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:store_promotions/src/domain/model/promotion_id.dart';

/// What store_promotions needs from outside.
abstract interface class StorePromotionsNavigator {
  /// Leaves the feature: open promotion.
  void openPromotion(PromotionId id);
}
