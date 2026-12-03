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
import 'package:profile_overview/src/domain/repository/profile_overview_repository.dart'
    as _i952;
import 'package:profile_overview/src/navigator/profile_overview_navigator.dart'
    as _i123;
import 'package:profile_overview/src/presentation/bloc/creators_bloc.dart'
    as _i489;
import 'package:profile_overview/src/presentation/bloc/places_bloc.dart'
    as _i408;
import 'package:profile_overview/src/presentation/bloc/teams_bloc.dart'
    as _i624;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i952.ProfileOverviewRepository>(
      () => _i952.ProfileOverviewRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i489.CreatorsBloc>(
      () => _i489.CreatorsBloc(
        gh<_i952.ProfileOverviewRepository>(),
        gh<_i123.ProfileOverviewNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i408.PlacesBloc>(
      () => _i408.PlacesBloc(
        gh<_i952.ProfileOverviewRepository>(),
        gh<_i123.ProfileOverviewNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i624.TeamsBloc>(
      () => _i624.TeamsBloc(
        gh<_i952.ProfileOverviewRepository>(),
        gh<_i123.ProfileOverviewNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
