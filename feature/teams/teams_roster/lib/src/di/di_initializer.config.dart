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
import 'package:teams_roster/src/domain/api/teams_roster_api.dart' as _i999;
import 'package:teams_roster/src/domain/repository/teams_roster_repository.dart'
    as _i945;
import 'package:teams_roster/src/flow/teams_roster_flow_state.dart' as _i998;
import 'package:teams_roster/src/navigator/teams_roster_navigator.dart'
    as _i614;
import 'package:teams_roster/src/presentation/bloc/team_details_bloc.dart'
    as _i987;
import 'package:teams_roster/src/presentation/bloc/team_favourite_bloc.dart'
    as _i421;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i999.TeamsRosterApi>(
      () => _i999.TeamsRosterApi(gh<_i361.Dio>()),
    );
    gh.factory<_i945.TeamsRosterRepository>(
      () => _i945.TeamsRosterRepository(gh<_i999.TeamsRosterApi>()),
    );
    gh.factory<_i421.TeamFavouriteBloc>(
      () => _i421.TeamFavouriteBloc(
        gh<_i945.TeamsRosterRepository>(),
        gh<_i551.FeatureFlowController<_i998.TeamsRosterFlowState>>(),
        gh<_i614.TeamsRosterNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i987.TeamDetailsBloc>(
      () => _i987.TeamDetailsBloc(
        gh<_i945.TeamsRosterRepository>(),
        gh<_i551.FeatureFlowController<_i998.TeamsRosterFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
