// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:discovery_explore/src/domain/repository/discovery_explore_repository.dart'
    as _i434;
import 'package:discovery_explore/src/navigator/discovery_explore_navigator.dart'
    as _i1054;
import 'package:discovery_explore/src/presentation/bloc/creators_bloc.dart'
    as _i35;
import 'package:discovery_explore/src/presentation/bloc/locations_bloc.dart'
    as _i681;
import 'package:discovery_explore/src/presentation/bloc/teams_bloc.dart'
    as _i717;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i434.DiscoveryExploreRepository>(
      () => _i434.DiscoveryExploreRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i35.CreatorsBloc>(
      () => _i35.CreatorsBloc(
        gh<_i434.DiscoveryExploreRepository>(),
        gh<_i1054.DiscoveryExploreNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i681.LocationsBloc>(
      () => _i681.LocationsBloc(
        gh<_i434.DiscoveryExploreRepository>(),
        gh<_i1054.DiscoveryExploreNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i717.TeamsBloc>(
      () => _i717.TeamsBloc(
        gh<_i434.DiscoveryExploreRepository>(),
        gh<_i1054.DiscoveryExploreNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
