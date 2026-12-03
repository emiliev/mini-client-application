// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:creators_search/src/di/di_module.dart' as _i328;
import 'package:creators_search/src/domain/api/creators_search_api.dart'
    as _i311;
import 'package:creators_search/src/domain/repository/creators_search_repository.dart'
    as _i791;
import 'package:creators_search/src/flow/creators_search_flow_state.dart'
    as _i910;
import 'package:creators_search/src/navigator/creators_search_navigator.dart'
    as _i851;
import 'package:creators_search/src/presentation/bloc/creators_search_bloc.dart'
    as _i403;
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
    final creatorsSearchModule = _$CreatorsSearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => creatorsSearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i311.CreatorsSearchApi>(
      () => _i311.CreatorsSearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i791.CreatorsSearchRepository>(
      () => _i791.CreatorsSearchRepository(gh<_i311.CreatorsSearchApi>()),
    );
    gh.factory<_i403.CreatorsSearchBloc>(
      () => _i403.CreatorsSearchBloc(
        gh<_i791.CreatorsSearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i910.CreatorsSearchFlowState>>(),
        gh<_i851.CreatorsSearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$CreatorsSearchModule extends _i328.CreatorsSearchModule {}
