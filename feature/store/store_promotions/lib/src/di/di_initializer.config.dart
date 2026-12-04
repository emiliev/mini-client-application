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
import 'package:store_promotions/src/domain/api/store_promotions_api.dart'
    as _i463;
import 'package:store_promotions/src/domain/model/promotion.dart' as _i726;
import 'package:store_promotions/src/domain/repository/store_promotions_repository.dart'
    as _i98;
import 'package:store_promotions/src/flow/store_promotions_flow_state.dart'
    as _i613;
import 'package:store_promotions/src/navigator/store_promotions_navigator.dart'
    as _i146;
import 'package:store_promotions/src/presentation/bloc/promotion_preview_bloc.dart'
    as _i908;
import 'package:store_promotions/src/presentation/bloc/store_promotions_bloc.dart'
    as _i36;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i463.StorePromotionsApi>(
      () => _i463.StorePromotionsApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i908.PromotionPreviewBloc, _i726.Promotion, dynamic>(
      (promotion, _) => _i908.PromotionPreviewBloc(
        promotion,
        gh<_i146.StorePromotionsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i98.StorePromotionsRepository>(
      () => _i98.StorePromotionsRepository(gh<_i463.StorePromotionsApi>()),
    );
    gh.factory<_i36.StorePromotionsBloc>(
      () => _i36.StorePromotionsBloc(
        gh<_i98.StorePromotionsRepository>(),
        gh<_i551.FeatureFlowController<_i613.StorePromotionsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
