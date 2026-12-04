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
import 'package:store_orders/src/domain/api/store_orders_api.dart' as _i72;
import 'package:store_orders/src/domain/model/purchase.dart' as _i842;
import 'package:store_orders/src/domain/repository/store_orders_repository.dart'
    as _i508;
import 'package:store_orders/src/flow/store_orders_flow_state.dart' as _i37;
import 'package:store_orders/src/navigator/store_orders_navigator.dart'
    as _i759;
import 'package:store_orders/src/presentation/bloc/purchase_preview_bloc.dart'
    as _i929;
import 'package:store_orders/src/presentation/bloc/store_orders_bloc.dart'
    as _i69;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i72.StoreOrdersApi>(() => _i72.StoreOrdersApi(gh<_i361.Dio>()));
    gh.factoryParam<_i929.PurchasePreviewBloc, _i842.Purchase, dynamic>(
      (purchase, _) => _i929.PurchasePreviewBloc(
        purchase,
        gh<_i759.StoreOrdersNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i508.StoreOrdersRepository>(
      () => _i508.StoreOrdersRepository(gh<_i72.StoreOrdersApi>()),
    );
    gh.factory<_i69.StoreOrdersBloc>(
      () => _i69.StoreOrdersBloc(
        gh<_i508.StoreOrdersRepository>(),
        gh<_i551.FeatureFlowController<_i37.StoreOrdersFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
