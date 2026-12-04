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
import 'package:notifications_inbox/src/domain/api/notifications_inbox_api.dart'
    as _i609;
import 'package:notifications_inbox/src/domain/model/alert.dart' as _i1036;
import 'package:notifications_inbox/src/domain/repository/notifications_inbox_repository.dart'
    as _i405;
import 'package:notifications_inbox/src/flow/notifications_inbox_flow_state.dart'
    as _i851;
import 'package:notifications_inbox/src/navigator/notifications_inbox_navigator.dart'
    as _i679;
import 'package:notifications_inbox/src/presentation/bloc/alert_preview_bloc.dart'
    as _i117;
import 'package:notifications_inbox/src/presentation/bloc/notifications_inbox_bloc.dart'
    as _i1067;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i117.AlertPreviewBloc, _i1036.Alert, dynamic>(
      (alert, _) => _i117.AlertPreviewBloc(
        alert,
        gh<_i679.NotificationsInboxNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i609.NotificationsInboxApi>(
      () => _i609.NotificationsInboxApi(gh<_i361.Dio>()),
    );
    gh.factory<_i405.NotificationsInboxRepository>(
      () =>
          _i405.NotificationsInboxRepository(gh<_i609.NotificationsInboxApi>()),
    );
    gh.factory<_i1067.NotificationsInboxBloc>(
      () => _i1067.NotificationsInboxBloc(
        gh<_i405.NotificationsInboxRepository>(),
        gh<_i551.FeatureFlowController<_i851.NotificationsInboxFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
