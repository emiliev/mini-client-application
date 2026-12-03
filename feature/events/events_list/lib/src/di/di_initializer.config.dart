// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:events_list/src/domain/api/events_list_api.dart' as _i280;
import 'package:events_list/src/domain/model/event.dart' as _i788;
import 'package:events_list/src/domain/repository/events_list_repository.dart'
    as _i532;
import 'package:events_list/src/flow/events_list_flow_state.dart' as _i834;
import 'package:events_list/src/navigator/events_list_navigator.dart' as _i271;
import 'package:events_list/src/presentation/bloc/event_preview_bloc.dart'
    as _i824;
import 'package:events_list/src/presentation/bloc/events_list_bloc.dart'
    as _i672;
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
    gh.factory<_i280.EventsListApi>(() => _i280.EventsListApi(gh<_i361.Dio>()));
    gh.factory<_i532.EventsListRepository>(
      () => _i532.EventsListRepository(gh<_i280.EventsListApi>()),
    );
    gh.factory<_i672.EventsListBloc>(
      () => _i672.EventsListBloc(
        gh<_i532.EventsListRepository>(),
        gh<_i551.FeatureFlowController<_i834.EventsListFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i824.EventPreviewBloc, _i788.Event, dynamic>(
      (event, _) => _i824.EventPreviewBloc(
        event,
        gh<_i271.EventsListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
