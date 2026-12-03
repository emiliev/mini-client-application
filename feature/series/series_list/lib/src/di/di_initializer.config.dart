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
import 'package:series_list/src/domain/api/series_list_api.dart' as _i1022;
import 'package:series_list/src/domain/model/run.dart' as _i781;
import 'package:series_list/src/domain/repository/series_list_repository.dart'
    as _i569;
import 'package:series_list/src/flow/series_list_flow_state.dart' as _i369;
import 'package:series_list/src/navigator/series_list_navigator.dart' as _i876;
import 'package:series_list/src/presentation/bloc/run_preview_bloc.dart'
    as _i39;
import 'package:series_list/src/presentation/bloc/series_list_bloc.dart'
    as _i780;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i1022.SeriesListApi>(
      () => _i1022.SeriesListApi(gh<_i361.Dio>()),
    );
    gh.factory<_i569.SeriesListRepository>(
      () => _i569.SeriesListRepository(gh<_i1022.SeriesListApi>()),
    );
    gh.factory<_i780.SeriesListBloc>(
      () => _i780.SeriesListBloc(
        gh<_i569.SeriesListRepository>(),
        gh<_i551.FeatureFlowController<_i369.SeriesListFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i39.RunPreviewBloc, _i781.Run, dynamic>(
      (run, _) => _i39.RunPreviewBloc(
        run,
        gh<_i876.SeriesListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
