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
import 'package:teams_list/src/domain/api/teams_list_api.dart' as _i250;
import 'package:teams_list/src/domain/model/team.dart' as _i31;
import 'package:teams_list/src/domain/repository/teams_list_repository.dart'
    as _i795;
import 'package:teams_list/src/flow/teams_list_flow_state.dart' as _i474;
import 'package:teams_list/src/navigator/teams_list_navigator.dart' as _i544;
import 'package:teams_list/src/presentation/bloc/team_preview_bloc.dart'
    as _i1023;
import 'package:teams_list/src/presentation/bloc/teams_list_bloc.dart' as _i497;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i250.TeamsListApi>(() => _i250.TeamsListApi(gh<_i361.Dio>()));
    gh.factory<_i795.TeamsListRepository>(
      () => _i795.TeamsListRepository(gh<_i250.TeamsListApi>()),
    );
    gh.factoryParam<_i1023.TeamPreviewBloc, _i31.Team, dynamic>(
      (team, _) => _i1023.TeamPreviewBloc(
        team,
        gh<_i544.TeamsListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i497.TeamsListBloc>(
      () => _i497.TeamsListBloc(
        gh<_i795.TeamsListRepository>(),
        gh<_i551.FeatureFlowController<_i474.TeamsListFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
