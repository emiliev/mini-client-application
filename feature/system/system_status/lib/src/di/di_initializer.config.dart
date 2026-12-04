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
import 'package:system_status/src/domain/api/system_status_api.dart' as _i738;
import 'package:system_status/src/domain/repository/system_status_repository.dart'
    as _i303;
import 'package:system_status/src/flow/system_status_flow_state.dart' as _i605;
import 'package:system_status/src/navigator/system_status_navigator.dart'
    as _i694;
import 'package:system_status/src/presentation/bloc/service_details_bloc.dart'
    as _i96;
import 'package:system_status/src/presentation/bloc/service_favourite_bloc.dart'
    as _i730;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i738.SystemStatusApi>(
      () => _i738.SystemStatusApi(gh<_i361.Dio>()),
    );
    gh.factory<_i303.SystemStatusRepository>(
      () => _i303.SystemStatusRepository(gh<_i738.SystemStatusApi>()),
    );
    gh.factory<_i730.ServiceFavouriteBloc>(
      () => _i730.ServiceFavouriteBloc(
        gh<_i303.SystemStatusRepository>(),
        gh<_i551.FeatureFlowController<_i605.SystemStatusFlowState>>(),
        gh<_i694.SystemStatusNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i96.ServiceDetailsBloc>(
      () => _i96.ServiceDetailsBloc(
        gh<_i303.SystemStatusRepository>(),
        gh<_i551.FeatureFlowController<_i605.SystemStatusFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
