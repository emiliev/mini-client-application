import 'dart:async';

import 'package:commerce_wiring/src/di/commerce_clock.dart';
import 'package:commerce_wiring/src/di/di_initializer.dart';
import 'package:commerce_wiring/src/routes/commerce_generated_targets.dart';
import 'package:commerce_wiring/src/routes/route_targets.dart';
import 'package:commerce_wiring/src/routes/route_targets_impl.dart';
import 'package:community_comments/community_comments.dart'
    as community_comments;
import 'package:community_leaderboard/community_leaderboard.dart'
    as community_leaderboard;
import 'package:community_review_compose/community_review_compose.dart'
    as community_review_compose;
import 'package:community_reviews/community_reviews.dart' as community_reviews;
import 'package:get_it/get_it.dart';
import 'package:mc_di/mc_di.dart';
import 'package:store_catalog/store_catalog.dart' as store_catalog;
import 'package:store_checkout/store_checkout.dart' as store_checkout;
import 'package:store_home/store_home.dart';
import 'package:store_order_details/store_order_details.dart'
    as store_order_details;
import 'package:store_orders/store_orders.dart' as store_orders;
import 'package:store_product_details/store_product_details.dart'
    as store_product_details;
import 'package:store_promotions/store_promotions.dart' as store_promotions;

/// The commerce group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer`, the session and api auth before it in
/// the root list; a navigator reaches the router only when first used.
class CommerceWiringDIInitializer extends McDIInitializer {
  const CommerceWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const CommerceNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<CommerceRouteTargets>(
      () => CommerceRouteTargetsImpl(
        storeHome: getIt<StoreHomeNavigator>(),
        clock: commerceClock(getIt),
      ),
    );
    getIt.registerLazySingleton<CommerceGeneratedRouteTargets>(
      () => CommerceGeneratedRouteTargetsImpl(
        communityComments:
            getIt<community_comments.CommunityCommentsNavigator>(),
        communityLeaderboard:
            getIt<community_leaderboard.CommunityLeaderboardNavigator>(),
        communityReviewCompose:
            getIt<community_review_compose.CommunityReviewComposeNavigator>(),
        communityReviews: getIt<community_reviews.CommunityReviewsNavigator>(),
        storeCatalog: getIt<store_catalog.StoreCatalogNavigator>(),
        storeCheckout: getIt<store_checkout.StoreCheckoutNavigator>(),
        storeOrderDetails:
            getIt<store_order_details.StoreOrderDetailsNavigator>(),
        storeOrders: getIt<store_orders.StoreOrdersNavigator>(),
        storeProductDetails:
            getIt<store_product_details.StoreProductDetailsNavigator>(),
        storePromotions: getIt<store_promotions.StorePromotionsNavigator>(),
      ),
    );
  }
}
