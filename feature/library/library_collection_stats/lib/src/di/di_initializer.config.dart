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
import 'package:library_collection_stats/src/domain/repository/library_collection_stats_repository.dart'
    as _i411;
import 'package:library_collection_stats/src/navigator/library_collection_stats_navigator.dart'
    as _i785;
import 'package:library_collection_stats/src/presentation/bloc/favourites_bloc.dart'
    as _i570;
import 'package:library_collection_stats/src/presentation/bloc/owned_bloc.dart'
    as _i691;
import 'package:library_collection_stats/src/presentation/bloc/shelves_bloc.dart'
    as _i17;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i411.LibraryCollectionStatsRepository>(
      () => _i411.LibraryCollectionStatsRepository(gh<_i361.Dio>()),
    );
    gh.factory<_i570.FavouritesBloc>(
      () => _i570.FavouritesBloc(
        gh<_i411.LibraryCollectionStatsRepository>(),
        gh<_i785.LibraryCollectionStatsNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i691.OwnedBloc>(
      () => _i691.OwnedBloc(
        gh<_i411.LibraryCollectionStatsRepository>(),
        gh<_i785.LibraryCollectionStatsNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i17.ShelvesBloc>(
      () => _i17.ShelvesBloc(
        gh<_i411.LibraryCollectionStatsRepository>(),
        gh<_i785.LibraryCollectionStatsNavigator>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
