// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:commerce_wiring/src/navigators/community_comments_navigator_impl.dart'
    as _i1031;
import 'package:commerce_wiring/src/navigators/community_leaderboard_navigator_impl.dart'
    as _i665;
import 'package:commerce_wiring/src/navigators/community_review_compose_navigator_impl.dart'
    as _i138;
import 'package:commerce_wiring/src/navigators/community_reviews_navigator_impl.dart'
    as _i279;
import 'package:commerce_wiring/src/navigators/store_catalog_navigator_impl.dart'
    as _i1029;
import 'package:commerce_wiring/src/navigators/store_checkout_navigator_impl.dart'
    as _i6;
import 'package:commerce_wiring/src/navigators/store_home_navigator_impl.dart'
    as _i62;
import 'package:commerce_wiring/src/navigators/store_order_details_navigator_impl.dart'
    as _i936;
import 'package:commerce_wiring/src/navigators/store_orders_navigator_impl.dart'
    as _i196;
import 'package:commerce_wiring/src/navigators/store_product_details_navigator_impl.dart'
    as _i559;
import 'package:commerce_wiring/src/navigators/store_promotions_navigator_impl.dart'
    as _i311;
import 'package:community_comments/community_comments.dart' as _i81;
import 'package:community_leaderboard/community_leaderboard.dart' as _i358;
import 'package:community_review_compose/community_review_compose.dart'
    as _i365;
import 'package:community_reviews/community_reviews.dart' as _i533;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:store_catalog/store_catalog.dart' as _i805;
import 'package:store_checkout/store_checkout.dart' as _i1000;
import 'package:store_home/store_home.dart' as _i71;
import 'package:store_order_details/store_order_details.dart' as _i736;
import 'package:store_orders/store_orders.dart' as _i31;
import 'package:store_product_details/store_product_details.dart' as _i826;
import 'package:store_promotions/store_promotions.dart' as _i253;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i81.CommunityCommentsNavigator>(
      () => _i1031.CommunityCommentsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i365.CommunityReviewComposeNavigator>(
      () => _i138.CommunityReviewComposeNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i31.StoreOrdersNavigator>(
      () => _i196.StoreOrdersNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i826.StoreProductDetailsNavigator>(
      () => _i559.StoreProductDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i805.StoreCatalogNavigator>(
      () => _i1029.StoreCatalogNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i358.CommunityLeaderboardNavigator>(
      () => _i665.CommunityLeaderboardNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i736.StoreOrderDetailsNavigator>(
      () => _i936.StoreOrderDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i71.StoreHomeNavigator>(
      () => _i62.StoreHomeNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i533.CommunityReviewsNavigator>(
      () => _i279.CommunityReviewsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i1000.StoreCheckoutNavigator>(
      () => _i6.StoreCheckoutNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i253.StorePromotionsNavigator>(
      () => _i311.StorePromotionsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    return this;
  }
}
