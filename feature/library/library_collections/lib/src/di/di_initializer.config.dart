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
import 'package:library_collections/src/domain/api/library_collections_api.dart'
    as _i699;
import 'package:library_collections/src/domain/model/volume.dart' as _i925;
import 'package:library_collections/src/domain/repository/library_collections_repository.dart'
    as _i402;
import 'package:library_collections/src/flow/library_collections_flow_state.dart'
    as _i830;
import 'package:library_collections/src/navigator/library_collections_navigator.dart'
    as _i304;
import 'package:library_collections/src/presentation/bloc/library_collections_bloc.dart'
    as _i52;
import 'package:library_collections/src/presentation/bloc/volume_preview_bloc.dart'
    as _i156;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i156.VolumePreviewBloc, _i925.Volume, dynamic>(
      (volume, _) => _i156.VolumePreviewBloc(
        volume,
        gh<_i304.LibraryCollectionsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i699.LibraryCollectionsApi>(
      () => _i699.LibraryCollectionsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i402.LibraryCollectionsRepository>(
      () =>
          _i402.LibraryCollectionsRepository(gh<_i699.LibraryCollectionsApi>()),
    );
    gh.factory<_i52.LibraryCollectionsBloc>(
      () => _i52.LibraryCollectionsBloc(
        gh<_i402.LibraryCollectionsRepository>(),
        gh<_i551.FeatureFlowController<_i830.LibraryCollectionsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
