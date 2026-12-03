// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:events_details/src/domain/api/events_details_api.dart' as _i801;
import 'package:events_details/src/domain/repository/events_details_repository.dart'
    as _i403;
import 'package:events_details/src/flow/events_details_flow_state.dart' as _i20;
import 'package:events_details/src/navigator/events_details_navigator.dart'
    as _i1066;
import 'package:events_details/src/presentation/bloc/event_details_bloc.dart'
    as _i717;
import 'package:events_details/src/presentation/bloc/event_favourite_bloc.dart'
    as _i478;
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
    gh.factory<_i801.EventsDetailsApi>(
      () => _i801.EventsDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i403.EventsDetailsRepository>(
      () => _i403.EventsDetailsRepository(gh<_i801.EventsDetailsApi>()),
    );
    gh.factory<_i478.EventFavouriteBloc>(
      () => _i478.EventFavouriteBloc(
        gh<_i403.EventsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i20.EventsDetailsFlowState>>(),
        gh<_i1066.EventsDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i717.EventDetailsBloc>(
      () => _i717.EventDetailsBloc(
        gh<_i403.EventsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i20.EventsDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
