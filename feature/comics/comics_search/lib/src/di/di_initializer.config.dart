// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_search/src/di/di_module.dart' as _i726;
import 'package:comics_search/src/domain/api/comics_search_api.dart' as _i1019;
import 'package:comics_search/src/domain/repository/comics_search_repository.dart'
    as _i1051;
import 'package:comics_search/src/flow/comics_search_flow_state.dart' as _i955;
import 'package:comics_search/src/navigator/comics_search_navigator.dart'
    as _i604;
import 'package:comics_search/src/presentation/bloc/comics_search_bloc.dart'
    as _i571;
import 'package:dio/dio.dart' as _i361;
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
    final comicsSearchModule = _$ComicsSearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => comicsSearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i1019.ComicsSearchApi>(
      () => _i1019.ComicsSearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1051.ComicsSearchRepository>(
      () => _i1051.ComicsSearchRepository(gh<_i1019.ComicsSearchApi>()),
    );
    gh.factory<_i571.ComicsSearchBloc>(
      () => _i571.ComicsSearchBloc(
        gh<_i1051.ComicsSearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i955.ComicsSearchFlowState>>(),
        gh<_i604.ComicsSearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$ComicsSearchModule extends _i726.ComicsSearchModule {}
