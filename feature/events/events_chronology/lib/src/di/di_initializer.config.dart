// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:events_chronology/src/domain/api/events_chronology_api.dart'
    as _i396;
import 'package:events_chronology/src/domain/model/event.dart' as _i780;
import 'package:events_chronology/src/domain/repository/events_chronology_repository.dart'
    as _i176;
import 'package:events_chronology/src/flow/events_chronology_flow_state.dart'
    as _i414;
import 'package:events_chronology/src/navigator/events_chronology_navigator.dart'
    as _i668;
import 'package:events_chronology/src/presentation/bloc/event_preview_bloc.dart'
    as _i397;
import 'package:events_chronology/src/presentation/bloc/events_chronology_bloc.dart'
    as _i351;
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
    gh.factoryParam<_i397.EventPreviewBloc, _i780.Event, dynamic>(
      (event, _) => _i397.EventPreviewBloc(
        event,
        gh<_i668.EventsChronologyNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i396.EventsChronologyApi>(
      () => _i396.EventsChronologyApi(gh<_i361.Dio>()),
    );
    gh.factory<_i176.EventsChronologyRepository>(
      () => _i176.EventsChronologyRepository(gh<_i396.EventsChronologyApi>()),
    );
    gh.factory<_i351.EventsChronologyBloc>(
      () => _i351.EventsChronologyBloc(
        gh<_i176.EventsChronologyRepository>(),
        gh<_i551.FeatureFlowController<_i414.EventsChronologyFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
