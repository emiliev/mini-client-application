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
import 'package:insights_reading_stats/src/domain/repository/insights_reading_stats_repository.dart'
    as _i411;
import 'package:insights_reading_stats/src/navigator/insights_reading_stats_navigator.dart'
    as _i941;
import 'package:insights_reading_stats/src/presentation/bloc/collection_bloc.dart'
    as _i8;
import 'package:insights_reading_stats/src/presentation/bloc/downloads_bloc.dart'
    as _i967;
import 'package:insights_reading_stats/src/presentation/bloc/recent_bloc.dart'
    as _i998;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i411.InsightsReadingStatsRepository>(
      () => _i411.InsightsReadingStatsRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i8.CollectionBloc>(
      () => _i8.CollectionBloc(
        gh<_i411.InsightsReadingStatsRepository>(),
        gh<_i941.InsightsReadingStatsNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i967.DownloadsBloc>(
      () => _i967.DownloadsBloc(
        gh<_i411.InsightsReadingStatsRepository>(),
        gh<_i941.InsightsReadingStatsNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i998.RecentBloc>(
      () => _i998.RecentBloc(
        gh<_i411.InsightsReadingStatsRepository>(),
        gh<_i941.InsightsReadingStatsNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
