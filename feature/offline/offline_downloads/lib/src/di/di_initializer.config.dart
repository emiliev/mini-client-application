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
import 'package:offline_downloads/src/domain/api/offline_downloads_api.dart'
    as _i706;
import 'package:offline_downloads/src/domain/model/download.dart' as _i901;
import 'package:offline_downloads/src/domain/repository/offline_downloads_repository.dart'
    as _i313;
import 'package:offline_downloads/src/flow/offline_downloads_flow_state.dart'
    as _i947;
import 'package:offline_downloads/src/navigator/offline_downloads_navigator.dart'
    as _i971;
import 'package:offline_downloads/src/presentation/bloc/download_preview_bloc.dart'
    as _i780;
import 'package:offline_downloads/src/presentation/bloc/offline_downloads_bloc.dart'
    as _i433;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i706.OfflineDownloadsApi>(
      () => _i706.OfflineDownloadsApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i780.DownloadPreviewBloc, _i901.Download, dynamic>(
      (download, _) => _i780.DownloadPreviewBloc(
        download,
        gh<_i971.OfflineDownloadsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i313.OfflineDownloadsRepository>(
      () => _i313.OfflineDownloadsRepository(gh<_i706.OfflineDownloadsApi>()),
    );
    gh.factory<_i433.OfflineDownloadsBloc>(
      () => _i433.OfflineDownloadsBloc(
        gh<_i313.OfflineDownloadsRepository>(),
        gh<_i551.FeatureFlowController<_i947.OfflineDownloadsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
