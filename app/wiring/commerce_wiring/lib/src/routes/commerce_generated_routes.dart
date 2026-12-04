// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:commerce_wiring/src/routes/commerce_generated_targets.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';

part 'commerce_generated_routes.g.dart';

/// The commerce group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get commerceGeneratedRoutes => $appRoutes;

/// `/community-comments`: community_comments's flow (generated).
@TypedGoRoute<CommunityCommentsRoute>(
  path: '/community-comments',
  name: 'community_comments',
)
class CommunityCommentsRoute extends GoRouteData with $CommunityCommentsRoute {
  const CommunityCommentsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().communityComments();
}

/// `/community-leaderboard`: community_leaderboard's flow (generated).
@TypedGoRoute<CommunityLeaderboardRoute>(
  path: '/community-leaderboard',
  name: 'community_leaderboard',
)
class CommunityLeaderboardRoute extends GoRouteData
    with $CommunityLeaderboardRoute {
  const CommunityLeaderboardRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().communityLeaderboard();
}

/// `/me/community-review-compose`: community_review_compose's flow (generated).
@TypedGoRoute<CommunityReviewComposeRoute>(
  path: '/me/community-review-compose',
  name: 'community_review_compose',
)
class CommunityReviewComposeRoute extends GoRouteData
    with $CommunityReviewComposeRoute {
  const CommunityReviewComposeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FlowResultRoute<String>(
        extra: state.extra,
        builder: (complete) => diContainer<CommerceGeneratedRouteTargets>()
            .communityReviewCompose(onComplete: complete),
      );
}

/// `/community-reviews`: community_reviews's flow (generated).
@TypedGoRoute<CommunityReviewsRoute>(
  path: '/community-reviews',
  name: 'community_reviews',
)
class CommunityReviewsRoute extends GoRouteData with $CommunityReviewsRoute {
  const CommunityReviewsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().communityReviews();
}

/// `/store-catalog`: store_catalog's flow (generated).
@TypedGoRoute<StoreCatalogRoute>(path: '/store-catalog', name: 'store_catalog')
class StoreCatalogRoute extends GoRouteData with $StoreCatalogRoute {
  const StoreCatalogRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().storeCatalog();
}

/// `/me/store-checkout`: store_checkout's flow (generated).
@TypedGoRoute<StoreCheckoutRoute>(
  path: '/me/store-checkout',
  name: 'store_checkout',
)
class StoreCheckoutRoute extends GoRouteData with $StoreCheckoutRoute {
  const StoreCheckoutRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FlowResultRoute<String>(
        extra: state.extra,
        builder: (complete) => diContainer<CommerceGeneratedRouteTargets>()
            .storeCheckout(onComplete: complete),
      );
}

/// `/store-order-details/:id`: store_order_details's flow (generated).
@TypedGoRoute<StoreOrderDetailsRoute>(
  path: '/store-order-details/:id',
  name: 'store_order_details',
)
class StoreOrderDetailsRoute extends GoRouteData with $StoreOrderDetailsRoute {
  const StoreOrderDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().storeOrderDetails(id);
}

/// `/store-orders`: store_orders's flow (generated).
@TypedGoRoute<StoreOrdersRoute>(path: '/store-orders', name: 'store_orders')
class StoreOrdersRoute extends GoRouteData with $StoreOrdersRoute {
  const StoreOrdersRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().storeOrders();
}

/// `/store-product-details/:id`: store_product_details's flow (generated).
@TypedGoRoute<StoreProductDetailsRoute>(
  path: '/store-product-details/:id',
  name: 'store_product_details',
)
class StoreProductDetailsRoute extends GoRouteData
    with $StoreProductDetailsRoute {
  const StoreProductDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().storeProductDetails(id);
}

/// `/store-promotions`: store_promotions's flow (generated).
@TypedGoRoute<StorePromotionsRoute>(
  path: '/store-promotions',
  name: 'store_promotions',
)
class StorePromotionsRoute extends GoRouteData with $StorePromotionsRoute {
  const StorePromotionsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<CommerceGeneratedRouteTargets>().storePromotions();
}
