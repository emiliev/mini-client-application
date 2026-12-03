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
import 'package:mc_paging/mc_paging.dart' as _i470;
import 'package:mc_storage/mc_storage.dart' as _i819;
import 'package:series_search/src/di/di_module.dart' as _i471;
import 'package:series_search/src/domain/api/series_search_api.dart' as _i24;
import 'package:series_search/src/domain/repository/series_search_repository.dart'
    as _i310;
import 'package:series_search/src/flow/series_search_flow_state.dart' as _i409;
import 'package:series_search/src/navigator/series_search_navigator.dart'
    as _i829;
import 'package:series_search/src/presentation/bloc/series_search_bloc.dart'
    as _i14;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final seriesSearchModule = _$SeriesSearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => seriesSearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i24.SeriesSearchApi>(
      () => _i24.SeriesSearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i310.SeriesSearchRepository>(
      () => _i310.SeriesSearchRepository(gh<_i24.SeriesSearchApi>()),
    );
    gh.factory<_i14.SeriesSearchBloc>(
      () => _i14.SeriesSearchBloc(
        gh<_i310.SeriesSearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i409.SeriesSearchFlowState>>(),
        gh<_i829.SeriesSearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$SeriesSearchModule extends _i471.SeriesSearchModule {}
