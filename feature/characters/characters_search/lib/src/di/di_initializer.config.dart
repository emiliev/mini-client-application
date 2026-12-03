// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:characters_search/src/di/di_module.dart' as _i291;
import 'package:characters_search/src/domain/api/characters_search_api.dart'
    as _i367;
import 'package:characters_search/src/domain/repository/characters_search_repository.dart'
    as _i1031;
import 'package:characters_search/src/flow/characters_search_flow_state.dart'
    as _i21;
import 'package:characters_search/src/navigator/characters_search_navigator.dart'
    as _i102;
import 'package:characters_search/src/presentation/bloc/characters_search_bloc.dart'
    as _i294;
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
    final charactersSearchModule = _$CharactersSearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => charactersSearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i367.CharactersSearchApi>(
      () => _i367.CharactersSearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1031.CharactersSearchRepository>(
      () => _i1031.CharactersSearchRepository(gh<_i367.CharactersSearchApi>()),
    );
    gh.factory<_i294.CharactersSearchBloc>(
      () => _i294.CharactersSearchBloc(
        gh<_i1031.CharactersSearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i21.CharactersSearchFlowState>>(),
        gh<_i102.CharactersSearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$CharactersSearchModule extends _i291.CharactersSearchModule {}
