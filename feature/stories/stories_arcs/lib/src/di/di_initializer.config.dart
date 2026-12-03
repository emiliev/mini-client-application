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
import 'package:stories_arcs/src/domain/api/stories_arcs_api.dart' as _i639;
import 'package:stories_arcs/src/domain/model/arc.dart' as _i155;
import 'package:stories_arcs/src/domain/repository/stories_arcs_repository.dart'
    as _i1022;
import 'package:stories_arcs/src/flow/stories_arcs_flow_state.dart' as _i685;
import 'package:stories_arcs/src/navigator/stories_arcs_navigator.dart' as _i73;
import 'package:stories_arcs/src/presentation/bloc/arc_preview_bloc.dart'
    as _i871;
import 'package:stories_arcs/src/presentation/bloc/stories_arcs_bloc.dart'
    as _i238;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i871.ArcPreviewBloc, _i155.Arc, dynamic>(
      (arc, _) => _i871.ArcPreviewBloc(
        arc,
        gh<_i73.StoriesArcsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i639.StoriesArcsApi>(
      () => _i639.StoriesArcsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1022.StoriesArcsRepository>(
      () => _i1022.StoriesArcsRepository(gh<_i639.StoriesArcsApi>()),
    );
    gh.factory<_i238.StoriesArcsBloc>(
      () => _i238.StoriesArcsBloc(
        gh<_i1022.StoriesArcsRepository>(),
        gh<_i551.FeatureFlowController<_i685.StoriesArcsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
