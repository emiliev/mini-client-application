// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:commerce_wiring/commerce_wiring.dart';
import 'package:commerce_wiring/src/navigators/community_comments_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/community_leaderboard_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/community_reviews_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/store_catalog_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/store_order_details_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/store_orders_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/store_product_details_navigator_impl.dart';
import 'package:commerce_wiring/src/navigators/store_promotions_navigator_impl.dart';
import 'package:community_comments/community_comments.dart'
    as community_comments;
import 'package:community_leaderboard/community_leaderboard.dart'
    as community_leaderboard;
import 'package:community_review_compose/community_review_compose.dart'
    as community_review_compose;
import 'package:community_reviews/community_reviews.dart' as community_reviews;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:mc_session/mc_session.dart';
import 'package:store_catalog/store_catalog.dart' as store_catalog;
import 'package:store_checkout/store_checkout.dart' as store_checkout;
import 'package:store_orders/store_orders.dart' as store_orders;
import 'package:store_promotions/store_promotions.dart' as store_promotions;

/// Stands in for community_review_compose's flow: one tap completes it.
class _FakeCommunityReviewCompose
    extends community_review_compose.CommunityReviewComposeFlow {
  const _FakeCommunityReviewCompose({
    required super.navigator,
    required super.onComplete,
  });

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => onComplete(
      const community_review_compose.ReviewId(
        'result-community_review_compose',
      ),
    ),
    child: const Text('complete community_review_compose'),
  );
}

class _NavCommunityReviewCompose
    implements community_review_compose.CommunityReviewComposeNavigator {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Stands in for store_checkout's flow: one tap completes it.
class _FakeStoreCheckout extends store_checkout.StoreCheckoutFlow {
  const _FakeStoreCheckout({
    required super.navigator,
    required super.onComplete,
  });

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () =>
        onComplete(const store_checkout.PurchaseId('result-store_checkout')),
    child: const Text('complete store_checkout'),
  );
}

class _NavStoreCheckout implements store_checkout.StoreCheckoutNavigator {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// The group's targets with each result flow faked; nothing else is built.
class _Targets implements CommerceGeneratedRouteTargets {
  @override
  community_review_compose.CommunityReviewComposeFlow communityReviewCompose({
    required ValueChanged<String?> onComplete,
  }) => _FakeCommunityReviewCompose(
    navigator: _NavCommunityReviewCompose(),
    onComplete: (r) => onComplete(r?.value),
  );

  @override
  store_checkout.StoreCheckoutFlow storeCheckout({
    required ValueChanged<String?> onComplete,
  }) => _FakeStoreCheckout(
    navigator: _NavStoreCheckout(),
    onComplete: (r) => onComplete(r?.value),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Nobody is signed in: `requestSignIn` opens the sign-in screen.
class _SignedOut implements SessionReader {
  @override
  bool get isSignedIn => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets(
    'the community_review_compose route returns its flow\'s result to the caller (GeneratedFlows)',
    (tester) async {
      await resetDIContainer();
      addTearDown(resetDIContainer);
      await initializeDIContainer([
        McDIInitializer(
          (getIt, _) => getIt.registerSingleton<CommerceGeneratedRouteTargets>(
            _Targets(),
          ),
        ),
      ]);
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          ...commerceGeneratedRoutes,
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final result = GeneratedFlows.communityReviewCompose(router);
      await tester.pumpAndSettle();
      await tester.tap(find.text('complete community_review_compose'));
      await tester.pumpAndSettle();
      expect(await result, 'result-community_review_compose');
      expect(router.state.uri.path, '/', reason: 'the route popped itself');
    },
  );

  testWidgets(
    'the store_checkout route returns its flow\'s result to the caller (GeneratedFlows)',
    (tester) async {
      await resetDIContainer();
      addTearDown(resetDIContainer);
      await initializeDIContainer([
        McDIInitializer(
          (getIt, _) => getIt.registerSingleton<CommerceGeneratedRouteTargets>(
            _Targets(),
          ),
        ),
      ]);
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          ...commerceGeneratedRoutes,
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final result = GeneratedFlows.storeCheckout(router);
      await tester.pumpAndSettle();
      await tester.tap(find.text('complete store_checkout'));
      await tester.pumpAndSettle();
      expect(await result, 'result-store_checkout');
      expect(router.state.uri.path, '/', reason: 'the route popped itself');
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of community_comments\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = CommunityCommentsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openComment(const community_comments.CommentId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openComment'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of community_leaderboard\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = CommunityLeaderboardNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openLeader(const community_leaderboard.LeaderId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openLeader'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of community_reviews\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = CommunityReviewsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openReview(const community_reviews.ReviewId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openReview'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of store_catalog\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = StoreCatalogNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openProduct(const store_catalog.ProductId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.storeProductDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of store_order_details\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = StoreOrderDetailsNavigatorImpl(routerRef, _SignedOut());
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of store_orders\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = StoreOrdersNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openPurchase(const store_orders.PurchaseId(1));
      await tester.pumpAndSettle();
      expect(at(), GeneratedLocations.storeOrderDetails(1));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of store_product_details\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = StoreProductDetailsNavigatorImpl(
        routerRef,
        _SignedOut(),
      );
      String at() => router.state.uri.toString();
      unawaited(navigator.requestSignIn());
      await tester.pumpAndSettle();
      expect(Uri.parse(at()).path, Uri.parse(AppLocations.signIn()).path);
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  testWidgets(
    'T-0087-AC4 every intent of store_promotions\'s navigator pushes a route',
    (tester) async {
      final router = GoRouter(
        routes: [
          GoRoute(path: '/', builder: (context, state) => const SizedBox()),
          GoRoute(
            path: '/:s1',
            builder: (context, state) => const SizedBox(),
            routes: [
              GoRoute(
                path: ':s2',
                builder: (context, state) => const SizedBox(),
                routes: [
                  GoRoute(
                    path: ':s3',
                    builder: (context, state) => const SizedBox(),
                  ),
                ],
              ),
            ],
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      final routerRef = RouterRef()..attach(router);
      final navigator = StorePromotionsNavigatorImpl(routerRef);
      String at() => router.state.uri.toString();
      navigator.openPromotion(const store_promotions.PromotionId(1));
      await tester.pumpAndSettle();
      expect(at(), AppLocations.placeholder(1, label: 'openPromotion'));
      router.go('/');
      await tester.pumpAndSettle();
    },
  );

  test('every GeneratedLocations entry of the commerce group equals its typed route', () {
    expect(
      GeneratedLocations.communityComments,
      const CommunityCommentsRoute().location,
    );
    expect(
      GeneratedLocations.communityLeaderboard,
      const CommunityLeaderboardRoute().location,
    );
    expect(
      GeneratedLocations.communityReviewCompose,
      const CommunityReviewComposeRoute().location,
    );
    expect(
      GeneratedLocations.communityReviews,
      const CommunityReviewsRoute().location,
    );
    expect(GeneratedLocations.storeCatalog, const StoreCatalogRoute().location);
    expect(
      GeneratedLocations.storeCheckout,
      const StoreCheckoutRoute().location,
    );
    expect(
      GeneratedLocations.storeOrderDetails(550008),
      const StoreOrderDetailsRoute(id: 550008).location,
    );
    expect(GeneratedLocations.storeOrders, const StoreOrdersRoute().location);
    expect(
      GeneratedLocations.storeProductDetails(540018),
      const StoreProductDetailsRoute(id: 540018).location,
    );
    expect(
      GeneratedLocations.storePromotions,
      const StorePromotionsRoute().location,
    );
  });

  test('every route of the commerce group is named and absolute', () {
    final routes = commerceGeneratedRoutes.whereType<GoRoute>().toList();
    expect(routes.map((r) => r.name).toList(), [
      'community_comments',
      'community_leaderboard',
      'community_review_compose',
      'community_reviews',
      'store_catalog',
      'store_checkout',
      'store_order_details',
      'store_orders',
      'store_product_details',
      'store_promotions',
    ]);
    expect(routes.every((r) => r.path.startsWith('/')), isTrue);
  });
}
