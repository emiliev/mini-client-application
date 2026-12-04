// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commerce_generated_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $communityCommentsRoute,
  $communityLeaderboardRoute,
  $communityReviewComposeRoute,
  $communityReviewsRoute,
  $storeCatalogRoute,
  $storeCheckoutRoute,
  $storeOrderDetailsRoute,
  $storeOrdersRoute,
  $storeProductDetailsRoute,
  $storePromotionsRoute,
];

RouteBase get $communityCommentsRoute => GoRouteData.$route(
  path: '/community-comments',
  name: 'community_comments',
  hasOverriddenOnExit: false,
  factory: $CommunityCommentsRoute._fromState,
);

mixin $CommunityCommentsRoute on GoRouteData {
  static CommunityCommentsRoute _fromState(GoRouterState state) =>
      const CommunityCommentsRoute();

  @override
  String get location => GoRouteData.$location('/community-comments');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $communityLeaderboardRoute => GoRouteData.$route(
  path: '/community-leaderboard',
  name: 'community_leaderboard',
  hasOverriddenOnExit: false,
  factory: $CommunityLeaderboardRoute._fromState,
);

mixin $CommunityLeaderboardRoute on GoRouteData {
  static CommunityLeaderboardRoute _fromState(GoRouterState state) =>
      const CommunityLeaderboardRoute();

  @override
  String get location => GoRouteData.$location('/community-leaderboard');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $communityReviewComposeRoute => GoRouteData.$route(
  path: '/me/community-review-compose',
  name: 'community_review_compose',
  hasOverriddenOnExit: false,
  factory: $CommunityReviewComposeRoute._fromState,
);

mixin $CommunityReviewComposeRoute on GoRouteData {
  static CommunityReviewComposeRoute _fromState(GoRouterState state) =>
      const CommunityReviewComposeRoute();

  @override
  String get location => GoRouteData.$location('/me/community-review-compose');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $communityReviewsRoute => GoRouteData.$route(
  path: '/community-reviews',
  name: 'community_reviews',
  hasOverriddenOnExit: false,
  factory: $CommunityReviewsRoute._fromState,
);

mixin $CommunityReviewsRoute on GoRouteData {
  static CommunityReviewsRoute _fromState(GoRouterState state) =>
      const CommunityReviewsRoute();

  @override
  String get location => GoRouteData.$location('/community-reviews');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $storeCatalogRoute => GoRouteData.$route(
  path: '/store-catalog',
  name: 'store_catalog',
  hasOverriddenOnExit: false,
  factory: $StoreCatalogRoute._fromState,
);

mixin $StoreCatalogRoute on GoRouteData {
  static StoreCatalogRoute _fromState(GoRouterState state) =>
      const StoreCatalogRoute();

  @override
  String get location => GoRouteData.$location('/store-catalog');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $storeCheckoutRoute => GoRouteData.$route(
  path: '/me/store-checkout',
  name: 'store_checkout',
  hasOverriddenOnExit: false,
  factory: $StoreCheckoutRoute._fromState,
);

mixin $StoreCheckoutRoute on GoRouteData {
  static StoreCheckoutRoute _fromState(GoRouterState state) =>
      const StoreCheckoutRoute();

  @override
  String get location => GoRouteData.$location('/me/store-checkout');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $storeOrderDetailsRoute => GoRouteData.$route(
  path: '/store-order-details/:id',
  name: 'store_order_details',
  hasOverriddenOnExit: false,
  factory: $StoreOrderDetailsRoute._fromState,
);

mixin $StoreOrderDetailsRoute on GoRouteData {
  static StoreOrderDetailsRoute _fromState(GoRouterState state) =>
      StoreOrderDetailsRoute(id: int.parse(state.pathParameters['id']!));

  StoreOrderDetailsRoute get _self => this as StoreOrderDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/store-order-details/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $storeOrdersRoute => GoRouteData.$route(
  path: '/store-orders',
  name: 'store_orders',
  hasOverriddenOnExit: false,
  factory: $StoreOrdersRoute._fromState,
);

mixin $StoreOrdersRoute on GoRouteData {
  static StoreOrdersRoute _fromState(GoRouterState state) =>
      const StoreOrdersRoute();

  @override
  String get location => GoRouteData.$location('/store-orders');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $storeProductDetailsRoute => GoRouteData.$route(
  path: '/store-product-details/:id',
  name: 'store_product_details',
  hasOverriddenOnExit: false,
  factory: $StoreProductDetailsRoute._fromState,
);

mixin $StoreProductDetailsRoute on GoRouteData {
  static StoreProductDetailsRoute _fromState(GoRouterState state) =>
      StoreProductDetailsRoute(id: int.parse(state.pathParameters['id']!));

  StoreProductDetailsRoute get _self => this as StoreProductDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/store-product-details/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $storePromotionsRoute => GoRouteData.$route(
  path: '/store-promotions',
  name: 'store_promotions',
  hasOverriddenOnExit: false,
  factory: $StorePromotionsRoute._fromState,
);

mixin $StorePromotionsRoute on GoRouteData {
  static StorePromotionsRoute _fromState(GoRouterState state) =>
      const StorePromotionsRoute();

  @override
  String get location => GoRouteData.$location('/store-promotions');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
