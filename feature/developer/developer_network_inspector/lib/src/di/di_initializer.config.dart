// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:developer_network_inspector/src/domain/api/developer_network_inspector_api.dart'
    as _i642;
import 'package:developer_network_inspector/src/domain/model/request.dart'
    as _i990;
import 'package:developer_network_inspector/src/domain/repository/developer_network_inspector_repository.dart'
    as _i342;
import 'package:developer_network_inspector/src/flow/developer_network_inspector_flow_state.dart'
    as _i423;
import 'package:developer_network_inspector/src/navigator/developer_network_inspector_navigator.dart'
    as _i548;
import 'package:developer_network_inspector/src/presentation/bloc/developer_network_inspector_bloc.dart'
    as _i358;
import 'package:developer_network_inspector/src/presentation/bloc/request_preview_bloc.dart'
    as _i18;
import 'package:dio/dio.dart' as _i361;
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
    gh.factory<_i642.DeveloperNetworkInspectorApi>(
      () => _i642.DeveloperNetworkInspectorApi(gh<_i361.Dio>()),
    );
    gh.factory<_i342.DeveloperNetworkInspectorRepository>(
      () => _i342.DeveloperNetworkInspectorRepository(
        gh<_i642.DeveloperNetworkInspectorApi>(),
      ),
    );
    gh.factory<_i358.DeveloperNetworkInspectorBloc>(
      () => _i358.DeveloperNetworkInspectorBloc(
        gh<_i342.DeveloperNetworkInspectorRepository>(),
        gh<
          _i551.FeatureFlowController<_i423.DeveloperNetworkInspectorFlowState>
        >(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i18.RequestPreviewBloc, _i990.Request, dynamic>(
      (request, _) => _i18.RequestPreviewBloc(
        request,
        gh<_i548.DeveloperNetworkInspectorNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
