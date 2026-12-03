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
import 'package:series_details/src/domain/api/series_details_api.dart' as _i347;
import 'package:series_details/src/domain/repository/series_details_repository.dart'
    as _i412;
import 'package:series_details/src/flow/series_details_flow_state.dart'
    as _i189;
import 'package:series_details/src/navigator/series_details_navigator.dart'
    as _i31;
import 'package:series_details/src/presentation/bloc/run_details_bloc.dart'
    as _i999;
import 'package:series_details/src/presentation/bloc/run_favourite_bloc.dart'
    as _i292;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i347.SeriesDetailsApi>(
      () => _i347.SeriesDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i412.SeriesDetailsRepository>(
      () => _i412.SeriesDetailsRepository(gh<_i347.SeriesDetailsApi>()),
    );
    gh.factory<_i999.RunDetailsBloc>(
      () => _i999.RunDetailsBloc(
        gh<_i412.SeriesDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i189.SeriesDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i292.RunFavouriteBloc>(
      () => _i292.RunFavouriteBloc(
        gh<_i412.SeriesDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i189.SeriesDetailsFlowState>>(),
        gh<_i31.SeriesDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
