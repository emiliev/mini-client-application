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
import 'package:stories_search/src/di/di_module.dart' as _i879;
import 'package:stories_search/src/domain/api/stories_search_api.dart' as _i833;
import 'package:stories_search/src/domain/repository/stories_search_repository.dart'
    as _i683;
import 'package:stories_search/src/flow/stories_search_flow_state.dart'
    as _i665;
import 'package:stories_search/src/navigator/stories_search_navigator.dart'
    as _i741;
import 'package:stories_search/src/presentation/bloc/stories_search_bloc.dart'
    as _i231;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storiesSearchModule = _$StoriesSearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => storiesSearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i833.StoriesSearchApi>(
      () => _i833.StoriesSearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i683.StoriesSearchRepository>(
      () => _i683.StoriesSearchRepository(gh<_i833.StoriesSearchApi>()),
    );
    gh.factory<_i231.StoriesSearchBloc>(
      () => _i231.StoriesSearchBloc(
        gh<_i683.StoriesSearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i665.StoriesSearchFlowState>>(),
        gh<_i741.StoriesSearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$StoriesSearchModule extends _i879.StoriesSearchModule {}
