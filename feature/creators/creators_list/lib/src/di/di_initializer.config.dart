// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:creators_list/src/domain/api/creators_list_api.dart' as _i34;
import 'package:creators_list/src/domain/model/creator.dart' as _i1063;
import 'package:creators_list/src/domain/repository/creators_list_repository.dart'
    as _i1033;
import 'package:creators_list/src/flow/creators_list_flow_state.dart' as _i278;
import 'package:creators_list/src/navigator/creators_list_navigator.dart'
    as _i752;
import 'package:creators_list/src/presentation/bloc/creator_preview_bloc.dart'
    as _i497;
import 'package:creators_list/src/presentation/bloc/creators_list_bloc.dart'
    as _i905;
import 'package:dio/dio.dart' as _i361;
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
    gh.factory<_i34.CreatorsListApi>(
      () => _i34.CreatorsListApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1033.CreatorsListRepository>(
      () => _i1033.CreatorsListRepository(gh<_i34.CreatorsListApi>()),
    );
    gh.factoryParam<_i497.CreatorPreviewBloc, _i1063.Creator, dynamic>(
      (creator, _) => _i497.CreatorPreviewBloc(
        creator,
        gh<_i752.CreatorsListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i905.CreatorsListBloc>(
      () => _i905.CreatorsListBloc(
        gh<_i1033.CreatorsListRepository>(),
        gh<_i551.FeatureFlowController<_i278.CreatorsListFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
