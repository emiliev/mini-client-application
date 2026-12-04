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
import 'package:store_checkout/src/domain/repository/store_checkout_repository.dart'
    as _i790;
import 'package:store_checkout/src/flow/store_checkout_flow_state.dart'
    as _i893;
import 'package:store_checkout/src/presentation/bloc/store_checkout_bloc.dart'
    as _i881;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i790.StoreCheckoutRepository>(
      () => _i790.StoreCheckoutRepository(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i881.StoreCheckoutBloc>(
      () => _i881.StoreCheckoutBloc(
        gh<_i790.StoreCheckoutRepository>(),
        gh<_i551.FeatureFlowController<_i893.StoreCheckoutFlowState>>(),
        gh<_i884.SessionReader>(),
        gh<_i221.Monitoring>(),
      ),
      dispose: (i) => i.close(),
    );
    return this;
  }
}
