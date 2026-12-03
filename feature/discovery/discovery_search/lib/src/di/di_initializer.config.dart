// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:discovery_search/src/di/di_module.dart' as _i606;
import 'package:discovery_search/src/domain/api/discovery_search_api.dart'
    as _i57;
import 'package:discovery_search/src/domain/repository/discovery_search_repository.dart'
    as _i816;
import 'package:discovery_search/src/flow/discovery_search_flow_state.dart'
    as _i680;
import 'package:discovery_search/src/navigator/discovery_search_navigator.dart'
    as _i191;
import 'package:discovery_search/src/presentation/bloc/discovery_search_bloc.dart'
    as _i1063;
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
    final discoverySearchModule = _$DiscoverySearchModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => discoverySearchModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i57.DiscoverySearchApi>(
      () => _i57.DiscoverySearchApi(gh<_i361.Dio>()),
    );
    gh.factory<_i816.DiscoverySearchRepository>(
      () => _i816.DiscoverySearchRepository(gh<_i57.DiscoverySearchApi>()),
    );
    gh.factory<_i1063.DiscoverySearchBloc>(
      () => _i1063.DiscoverySearchBloc(
        gh<_i816.DiscoverySearchRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i680.DiscoverySearchFlowState>>(),
        gh<_i191.DiscoverySearchNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$DiscoverySearchModule extends _i606.DiscoverySearchModule {}
