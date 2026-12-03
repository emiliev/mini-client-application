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
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:teams_details/src/domain/api/teams_details_api.dart' as _i835;
import 'package:teams_details/src/domain/repository/teams_details_repository.dart'
    as _i555;
import 'package:teams_details/src/flow/teams_details_flow_state.dart' as _i1026;
import 'package:teams_details/src/navigator/teams_details_navigator.dart'
    as _i378;
import 'package:teams_details/src/presentation/bloc/team_details_bloc.dart'
    as _i887;
import 'package:teams_details/src/presentation/bloc/team_favourite_bloc.dart'
    as _i78;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i835.TeamsDetailsApi>(
      () => _i835.TeamsDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i555.TeamsDetailsRepository>(
      () => _i555.TeamsDetailsRepository(gh<_i835.TeamsDetailsApi>()),
    );
    gh.factory<_i78.TeamFavouriteBloc>(
      () => _i78.TeamFavouriteBloc(
        gh<_i555.TeamsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i1026.TeamsDetailsFlowState>>(),
        gh<_i378.TeamsDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i887.TeamDetailsBloc>(
      () => _i887.TeamDetailsBloc(
        gh<_i555.TeamsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i1026.TeamsDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
