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
import 'package:store_order_details/src/domain/api/store_order_details_api.dart'
    as _i194;
import 'package:store_order_details/src/domain/repository/store_order_details_repository.dart'
    as _i901;
import 'package:store_order_details/src/flow/store_order_details_flow_state.dart'
    as _i696;
import 'package:store_order_details/src/navigator/store_order_details_navigator.dart'
    as _i667;
import 'package:store_order_details/src/presentation/bloc/purchase_details_bloc.dart'
    as _i965;
import 'package:store_order_details/src/presentation/bloc/purchase_favourite_bloc.dart'
    as _i731;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i194.StoreOrderDetailsApi>(
      () => _i194.StoreOrderDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i901.StoreOrderDetailsRepository>(
      () => _i901.StoreOrderDetailsRepository(gh<_i194.StoreOrderDetailsApi>()),
    );
    gh.factory<_i965.PurchaseDetailsBloc>(
      () => _i965.PurchaseDetailsBloc(
        gh<_i901.StoreOrderDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i696.StoreOrderDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i731.PurchaseFavouriteBloc>(
      () => _i731.PurchaseFavouriteBloc(
        gh<_i901.StoreOrderDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i696.StoreOrderDetailsFlowState>>(),
        gh<_i667.StoreOrderDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
