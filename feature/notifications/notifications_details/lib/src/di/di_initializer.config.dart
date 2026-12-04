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
import 'package:notifications_details/src/domain/api/notifications_details_api.dart'
    as _i897;
import 'package:notifications_details/src/domain/repository/notifications_details_repository.dart'
    as _i1040;
import 'package:notifications_details/src/flow/notifications_details_flow_state.dart'
    as _i255;
import 'package:notifications_details/src/navigator/notifications_details_navigator.dart'
    as _i966;
import 'package:notifications_details/src/presentation/bloc/alert_details_bloc.dart'
    as _i509;
import 'package:notifications_details/src/presentation/bloc/alert_favourite_bloc.dart'
    as _i508;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i897.NotificationsDetailsApi>(
      () => _i897.NotificationsDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1040.NotificationsDetailsRepository>(
      () => _i1040.NotificationsDetailsRepository(
        gh<_i897.NotificationsDetailsApi>(),
      ),
    );
    gh.factory<_i508.AlertFavouriteBloc>(
      () => _i508.AlertFavouriteBloc(
        gh<_i1040.NotificationsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i255.NotificationsDetailsFlowState>>(),
        gh<_i966.NotificationsDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i509.AlertDetailsBloc>(
      () => _i509.AlertDetailsBloc(
        gh<_i1040.NotificationsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i255.NotificationsDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
