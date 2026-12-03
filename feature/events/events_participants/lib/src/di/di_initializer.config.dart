// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:events_participants/src/domain/api/events_participants_api.dart'
    as _i786;
import 'package:events_participants/src/domain/repository/events_participants_repository.dart'
    as _i87;
import 'package:events_participants/src/flow/events_participants_flow_state.dart'
    as _i617;
import 'package:events_participants/src/navigator/events_participants_navigator.dart'
    as _i641;
import 'package:events_participants/src/presentation/bloc/event_details_bloc.dart'
    as _i866;
import 'package:events_participants/src/presentation/bloc/event_favourite_bloc.dart'
    as _i1012;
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
    gh.factory<_i786.EventsParticipantsApi>(
      () => _i786.EventsParticipantsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i87.EventsParticipantsRepository>(
      () =>
          _i87.EventsParticipantsRepository(gh<_i786.EventsParticipantsApi>()),
    );
    gh.factory<_i866.EventDetailsBloc>(
      () => _i866.EventDetailsBloc(
        gh<_i87.EventsParticipantsRepository>(),
        gh<_i551.FeatureFlowController<_i617.EventsParticipantsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i1012.EventFavouriteBloc>(
      () => _i1012.EventFavouriteBloc(
        gh<_i87.EventsParticipantsRepository>(),
        gh<_i551.FeatureFlowController<_i617.EventsParticipantsFlowState>>(),
        gh<_i641.EventsParticipantsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
