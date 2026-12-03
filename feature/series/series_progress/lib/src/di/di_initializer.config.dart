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
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:series_progress/src/domain/repository/series_progress_repository.dart'
    as _i824;
import 'package:series_progress/src/navigator/series_progress_navigator.dart'
    as _i495;
import 'package:series_progress/src/presentation/bloc/continue_reading_bloc.dart'
    as _i660;
import 'package:series_progress/src/presentation/bloc/creators_bloc.dart'
    as _i855;
import 'package:series_progress/src/presentation/bloc/following_bloc.dart'
    as _i1063;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i824.SeriesProgressRepository>(
      () => _i824.SeriesProgressRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i660.ContinueReadingBloc>(
      () => _i660.ContinueReadingBloc(
        gh<_i824.SeriesProgressRepository>(),
        gh<_i495.SeriesProgressNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i855.CreatorsBloc>(
      () => _i855.CreatorsBloc(
        gh<_i824.SeriesProgressRepository>(),
        gh<_i495.SeriesProgressNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i1063.FollowingBloc>(
      () => _i1063.FollowingBloc(
        gh<_i824.SeriesProgressRepository>(),
        gh<_i495.SeriesProgressNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
