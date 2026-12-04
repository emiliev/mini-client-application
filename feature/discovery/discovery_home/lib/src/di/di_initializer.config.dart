// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:discovery_home/src/domain/repository/discovery_home_repository.dart'
    as _i278;
import 'package:discovery_home/src/navigator/discovery_home_navigator.dart'
    as _i423;
import 'package:discovery_home/src/presentation/bloc/events_bloc.dart' as _i550;
import 'package:discovery_home/src/presentation/bloc/issues_bloc.dart' as _i476;
import 'package:discovery_home/src/presentation/bloc/news_bloc.dart' as _i199;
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
    gh.factory<_i278.DiscoveryHomeRepository>(
      () => _i278.DiscoveryHomeRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i550.EventsBloc>(
      () => _i550.EventsBloc(
        gh<_i278.DiscoveryHomeRepository>(),
        gh<_i423.DiscoveryHomeNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i476.IssuesBloc>(
      () => _i476.IssuesBloc(
        gh<_i278.DiscoveryHomeRepository>(),
        gh<_i423.DiscoveryHomeNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i199.NewsBloc>(
      () => _i199.NewsBloc(
        gh<_i278.DiscoveryHomeRepository>(),
        gh<_i423.DiscoveryHomeNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
