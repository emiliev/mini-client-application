// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:store_home/src/domain/api/store_home_api.dart' as _i97;
import 'package:store_home/src/domain/model/store_clock.dart' as _i131;
import 'package:store_home/src/domain/repository/store_home_repository.dart'
    as _i125;
import 'package:store_home/src/flow/store_home_flow_state.dart' as _i48;
import 'package:store_home/src/navigator/store_home_navigator.dart' as _i275;
import 'package:store_home/src/presentation/bloc/banners_bloc.dart' as _i583;
import 'package:store_home/src/presentation/bloc/cart_summary_bloc.dart'
    as _i743;
import 'package:store_home/src/presentation/bloc/categories_bloc.dart' as _i919;
import 'package:store_home/src/presentation/bloc/category_products_bloc.dart'
    as _i498;
import 'package:store_home/src/presentation/bloc/deals_bloc.dart' as _i50;
import 'package:store_home/src/presentation/bloc/featured_bloc.dart' as _i456;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i97.StoreHomeApi>(() => _i97.StoreHomeApi(gh<_i361.Dio>()));
    gh.factory<_i125.StoreHomeRepository>(
      () => _i125.StoreHomeRepository(gh<_i97.StoreHomeApi>()),
    );
    gh.factory<_i919.CategoriesBloc>(
      () => _i919.CategoriesBloc(
        gh<_i125.StoreHomeRepository>(),
        gh<_i551.FeatureFlowController<_i48.StoreHomeFlowState>>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i456.FeaturedBloc>(
      () => _i456.FeaturedBloc(
        gh<_i125.StoreHomeRepository>(),
        gh<_i275.StoreHomeNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i743.CartSummaryBloc>(
      () => _i743.CartSummaryBloc(
        gh<_i125.StoreHomeRepository>(),
        gh<_i275.StoreHomeNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i498.CategoryProductsBloc>(
      () => _i498.CategoryProductsBloc(
        gh<_i125.StoreHomeRepository>(),
        gh<_i551.FeatureFlowController<_i48.StoreHomeFlowState>>(),
        gh<_i275.StoreHomeNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i583.BannersBloc>(
      () => _i583.BannersBloc(
        gh<_i125.StoreHomeRepository>(),
        gh<_i551.FeatureFlowController<_i48.StoreHomeFlowState>>(),
        gh<_i275.StoreHomeNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i50.DealsBloc>(
      () => _i50.DealsBloc(
        gh<_i125.StoreHomeRepository>(),
        gh<_i275.StoreHomeNavigator>(),
        gh<_i131.StoreClock>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
