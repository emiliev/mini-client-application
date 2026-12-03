// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:characters_timeline/src/domain/api/characters_timeline_api.dart'
    as _i1059;
import 'package:characters_timeline/src/domain/repository/characters_timeline_repository.dart'
    as _i970;
import 'package:characters_timeline/src/flow/characters_timeline_flow_state.dart'
    as _i383;
import 'package:characters_timeline/src/navigator/characters_timeline_navigator.dart'
    as _i1015;
import 'package:characters_timeline/src/presentation/bloc/moment_details_bloc.dart'
    as _i930;
import 'package:characters_timeline/src/presentation/bloc/moment_favourite_bloc.dart'
    as _i486;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_event_bus/mc_event_bus.dart' as _i599;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i1059.CharactersTimelineApi>(
      () => _i1059.CharactersTimelineApi(gh<_i361.Dio>()),
    );
    gh.factory<_i970.CharactersTimelineRepository>(
      () => _i970.CharactersTimelineRepository(
        gh<_i1059.CharactersTimelineApi>(),
      ),
    );
    gh.factory<_i930.MomentDetailsBloc>(
      () => _i930.MomentDetailsBloc(
        gh<_i970.CharactersTimelineRepository>(),
        gh<_i551.FeatureFlowController<_i383.CharactersTimelineFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i486.MomentFavouriteBloc>(
      () => _i486.MomentFavouriteBloc(
        gh<_i970.CharactersTimelineRepository>(),
        gh<_i551.FeatureFlowController<_i383.CharactersTimelineFlowState>>(),
        gh<_i1015.CharactersTimelineNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
