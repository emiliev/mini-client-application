// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:events_search/src/di/di_module.dart' as _i263;
import 'package:events_search/src/domain/api/events_search_api.dart' as _i764;
import 'package:events_search/src/domain/repository/events_search_repository.dart'
    as _i42;
import 'package:events_search/src/flow/events_search_flow_state.dart' as _i737;
import 'package:events_search/src/navigator/events_search_navigator.dart'
    as _i276;
import 'package:events_search/src/presentation/bloc/events_search_bloc.dart'
    as _i696;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_paging/mc_paging.dart' as _i470;
import 'package:mc_storage/mc_storage.dart' as _i819;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final eventsSearchModule = _$EventsSearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => eventsSearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i764.EventsSearchApi>(
      () => _i764.EventsSearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i42.EventsSearchRepository>(
      () => _i42.EventsSearchRepository(gh<_i764.EventsSearchApi>()),
    );
    gh.factory<_i696.EventsSearchBloc>(
      () => _i696.EventsSearchBloc(
        gh<_i42.EventsSearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i737.EventsSearchFlowState>>(),
        gh<_i276.EventsSearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$EventsSearchModule extends _i263.EventsSearchModule {}
