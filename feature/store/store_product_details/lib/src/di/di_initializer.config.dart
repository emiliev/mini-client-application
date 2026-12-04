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
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:store_product_details/src/domain/api/store_product_details_api.dart'
    as _i555;
import 'package:store_product_details/src/domain/repository/store_product_details_repository.dart'
    as _i1072;
import 'package:store_product_details/src/flow/store_product_details_flow_state.dart'
    as _i978;
import 'package:store_product_details/src/navigator/store_product_details_navigator.dart'
    as _i625;
import 'package:store_product_details/src/presentation/bloc/product_details_bloc.dart'
    as _i420;
import 'package:store_product_details/src/presentation/bloc/product_favourite_bloc.dart'
    as _i675;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i555.StoreProductDetailsApi>(
      () => _i555.StoreProductDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1072.StoreProductDetailsRepository>(
      () => _i1072.StoreProductDetailsRepository(
        gh<_i555.StoreProductDetailsApi>(),
      ),
    );
    gh.factory<_i420.ProductDetailsBloc>(
      () => _i420.ProductDetailsBloc(
        gh<_i1072.StoreProductDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i978.StoreProductDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i675.ProductFavouriteBloc>(
      () => _i675.ProductFavouriteBloc(
        gh<_i1072.StoreProductDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i978.StoreProductDetailsFlowState>>(),
        gh<_i625.StoreProductDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
