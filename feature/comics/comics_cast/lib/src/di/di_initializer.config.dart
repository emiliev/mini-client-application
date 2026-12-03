// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_cast/src/domain/api/comics_cast_api.dart' as _i67;
import 'package:comics_cast/src/domain/repository/comics_cast_repository.dart'
    as _i97;
import 'package:comics_cast/src/flow/comics_cast_flow_state.dart' as _i742;
import 'package:comics_cast/src/navigator/comics_cast_navigator.dart' as _i92;
import 'package:comics_cast/src/presentation/bloc/issue_details_bloc.dart'
    as _i16;
import 'package:comics_cast/src/presentation/bloc/issue_favourite_bloc.dart'
    as _i193;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i67.ComicsCastApi>(() => _i67.ComicsCastApi(gh<_i361.Dio>()));
    gh.factory<_i97.ComicsCastRepository>(
      () => _i97.ComicsCastRepository(gh<_i67.ComicsCastApi>()),
    );
    gh.factory<_i16.IssueDetailsBloc>(
      () => _i16.IssueDetailsBloc(
        gh<_i97.ComicsCastRepository>(),
        gh<_i551.FeatureFlowController<_i742.ComicsCastFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i193.IssueFavouriteBloc>(
      () => _i193.IssueFavouriteBloc(
        gh<_i97.ComicsCastRepository>(),
        gh<_i551.FeatureFlowController<_i742.ComicsCastFlowState>>(),
        gh<_i92.ComicsCastNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
