// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:community_comments/community_comments.dart'
    as community_comments;
import 'package:community_leaderboard/community_leaderboard.dart'
    as community_leaderboard;
import 'package:community_review_compose/community_review_compose.dart'
    as community_review_compose;
import 'package:community_reviews/community_reviews.dart' as community_reviews;
import 'package:flutter/foundation.dart';
import 'package:store_catalog/store_catalog.dart' as store_catalog;
import 'package:store_checkout/store_checkout.dart' as store_checkout;
import 'package:store_order_details/store_order_details.dart'
    as store_order_details;
import 'package:store_orders/store_orders.dart' as store_orders;
import 'package:store_product_details/store_product_details.dart'
    as store_product_details;
import 'package:store_promotions/store_promotions.dart' as store_promotions;

/// What the commerce group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class CommerceGeneratedRouteTargets {
  /// community_comments: `/community-comments`.
  community_comments.CommunityCommentsFlow communityComments();

  /// community_leaderboard: `/community-leaderboard`.
  community_leaderboard.CommunityLeaderboardFlow communityLeaderboard();

  /// community_review_compose: `/me/community-review-compose`.
  community_review_compose.CommunityReviewComposeFlow communityReviewCompose({
    required ValueChanged<String?> onComplete,
  });

  /// community_reviews: `/community-reviews`.
  community_reviews.CommunityReviewsFlow communityReviews();

  /// store_catalog: `/store-catalog`.
  store_catalog.StoreCatalogFlow storeCatalog();

  /// store_checkout: `/me/store-checkout`.
  store_checkout.StoreCheckoutFlow storeCheckout({
    required ValueChanged<String?> onComplete,
  });

  /// store_order_details: `/store-order-details/:id`.
  store_order_details.StoreOrderDetailsFlow storeOrderDetails(int id);

  /// store_orders: `/store-orders`.
  store_orders.StoreOrdersFlow storeOrders();

  /// store_product_details: `/store-product-details/:id`.
  store_product_details.StoreProductDetailsFlow storeProductDetails(int id);

  /// store_promotions: `/store-promotions`.
  store_promotions.StorePromotionsFlow storePromotions();
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class CommerceGeneratedRouteTargetsImpl
    implements CommerceGeneratedRouteTargets {
  const CommerceGeneratedRouteTargetsImpl({
    required community_comments.CommunityCommentsNavigator communityComments,
    required community_leaderboard.CommunityLeaderboardNavigator
    communityLeaderboard,
    required community_review_compose.CommunityReviewComposeNavigator
    communityReviewCompose,
    required community_reviews.CommunityReviewsNavigator communityReviews,
    required store_catalog.StoreCatalogNavigator storeCatalog,
    required store_checkout.StoreCheckoutNavigator storeCheckout,
    required store_order_details.StoreOrderDetailsNavigator storeOrderDetails,
    required store_orders.StoreOrdersNavigator storeOrders,
    required store_product_details.StoreProductDetailsNavigator
    storeProductDetails,
    required store_promotions.StorePromotionsNavigator storePromotions,
  }) : _communityComments = communityComments,
       _communityLeaderboard = communityLeaderboard,
       _communityReviewCompose = communityReviewCompose,
       _communityReviews = communityReviews,
       _storeCatalog = storeCatalog,
       _storeCheckout = storeCheckout,
       _storeOrderDetails = storeOrderDetails,
       _storeOrders = storeOrders,
       _storeProductDetails = storeProductDetails,
       _storePromotions = storePromotions;

  final community_comments.CommunityCommentsNavigator _communityComments;
  final community_leaderboard.CommunityLeaderboardNavigator
  _communityLeaderboard;
  final community_review_compose.CommunityReviewComposeNavigator
  _communityReviewCompose;
  final community_reviews.CommunityReviewsNavigator _communityReviews;
  final store_catalog.StoreCatalogNavigator _storeCatalog;
  final store_checkout.StoreCheckoutNavigator _storeCheckout;
  final store_order_details.StoreOrderDetailsNavigator _storeOrderDetails;
  final store_orders.StoreOrdersNavigator _storeOrders;
  final store_product_details.StoreProductDetailsNavigator _storeProductDetails;
  final store_promotions.StorePromotionsNavigator _storePromotions;

  @override
  community_comments.CommunityCommentsFlow communityComments() =>
      community_comments.CommunityCommentsFlow(navigator: _communityComments);

  @override
  community_leaderboard.CommunityLeaderboardFlow communityLeaderboard() =>
      community_leaderboard.CommunityLeaderboardFlow(
        navigator: _communityLeaderboard,
      );

  @override
  community_review_compose.CommunityReviewComposeFlow communityReviewCompose({
    required ValueChanged<String?> onComplete,
  }) => community_review_compose.CommunityReviewComposeFlow(
    navigator: _communityReviewCompose,
    onComplete: (result) => onComplete(result?.value),
  );

  @override
  community_reviews.CommunityReviewsFlow communityReviews() =>
      community_reviews.CommunityReviewsFlow(navigator: _communityReviews);

  @override
  store_catalog.StoreCatalogFlow storeCatalog() =>
      store_catalog.StoreCatalogFlow(navigator: _storeCatalog);

  @override
  store_checkout.StoreCheckoutFlow storeCheckout({
    required ValueChanged<String?> onComplete,
  }) => store_checkout.StoreCheckoutFlow(
    navigator: _storeCheckout,
    onComplete: (result) => onComplete(result?.value),
  );

  @override
  store_order_details.StoreOrderDetailsFlow storeOrderDetails(int id) =>
      store_order_details.StoreOrderDetailsFlow(
        navigator: _storeOrderDetails,
        purchaseId: store_order_details.PurchaseId(id),
      );

  @override
  store_orders.StoreOrdersFlow storeOrders() =>
      store_orders.StoreOrdersFlow(navigator: _storeOrders);

  @override
  store_product_details.StoreProductDetailsFlow storeProductDetails(int id) =>
      store_product_details.StoreProductDetailsFlow(
        navigator: _storeProductDetails,
        productId: store_product_details.ProductId(id),
      );

  @override
  store_promotions.StorePromotionsFlow storePromotions() =>
      store_promotions.StorePromotionsFlow(navigator: _storePromotions);
}
