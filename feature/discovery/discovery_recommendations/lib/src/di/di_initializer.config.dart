// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:discovery_recommendations/src/domain/api/discovery_recommendations_api.dart'
    as _i234;
import 'package:discovery_recommendations/src/domain/model/run.dart' as _i266;
import 'package:discovery_recommendations/src/domain/repository/discovery_recommendations_repository.dart'
    as _i327;
import 'package:discovery_recommendations/src/flow/discovery_recommendations_flow_state.dart'
    as _i936;
import 'package:discovery_recommendations/src/navigator/discovery_recommendations_navigator.dart'
    as _i827;
import 'package:discovery_recommendations/src/presentation/bloc/discovery_recommendations_bloc.dart'
    as _i481;
import 'package:discovery_recommendations/src/presentation/bloc/run_preview_bloc.dart'
    as _i1034;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i234.DiscoveryRecommendationsApi>(
      () => _i234.DiscoveryRecommendationsApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i1034.RunPreviewBloc, _i266.Run, dynamic>(
      (run, _) => _i1034.RunPreviewBloc(
        run,
        gh<_i827.DiscoveryRecommendationsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i327.DiscoveryRecommendationsRepository>(
      () => _i327.DiscoveryRecommendationsRepository(
        gh<_i234.DiscoveryRecommendationsApi>(),
      ),
    );
    gh.factory<_i481.DiscoveryRecommendationsBloc>(
      () => _i481.DiscoveryRecommendationsBloc(
        gh<_i327.DiscoveryRecommendationsRepository>(),
        gh<
          _i551.FeatureFlowController<_i936.DiscoveryRecommendationsFlowState>
        >(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
