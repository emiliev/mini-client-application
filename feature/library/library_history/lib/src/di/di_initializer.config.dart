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
import 'package:library_history/src/domain/api/library_history_api.dart'
    as _i53;
import 'package:library_history/src/domain/model/visit.dart' as _i57;
import 'package:library_history/src/domain/repository/library_history_repository.dart'
    as _i1045;
import 'package:library_history/src/flow/library_history_flow_state.dart'
    as _i893;
import 'package:library_history/src/navigator/library_history_navigator.dart'
    as _i21;
import 'package:library_history/src/presentation/bloc/library_history_bloc.dart'
    as _i980;
import 'package:library_history/src/presentation/bloc/visit_preview_bloc.dart'
    as _i501;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i501.VisitPreviewBloc, _i57.Visit, dynamic>(
      (visit, _) => _i501.VisitPreviewBloc(
        visit,
        gh<_i21.LibraryHistoryNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i53.LibraryHistoryApi>(
      () => _i53.LibraryHistoryApi(gh<_i361.Dio>()),
    );
    gh.factory<_i1045.LibraryHistoryRepository>(
      () => _i1045.LibraryHistoryRepository(gh<_i53.LibraryHistoryApi>()),
    );
    gh.factory<_i980.LibraryHistoryBloc>(
      () => _i980.LibraryHistoryBloc(
        gh<_i1045.LibraryHistoryRepository>(),
        gh<_i551.FeatureFlowController<_i893.LibraryHistoryFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
