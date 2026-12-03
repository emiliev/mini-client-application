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
import 'package:library_reading_lists/src/domain/api/library_reading_lists_api.dart'
    as _i906;
import 'package:library_reading_lists/src/domain/model/shelf.dart' as _i770;
import 'package:library_reading_lists/src/domain/repository/library_reading_lists_repository.dart'
    as _i395;
import 'package:library_reading_lists/src/flow/library_reading_lists_flow_state.dart'
    as _i485;
import 'package:library_reading_lists/src/navigator/library_reading_lists_navigator.dart'
    as _i37;
import 'package:library_reading_lists/src/presentation/bloc/library_reading_lists_bloc.dart'
    as _i994;
import 'package:library_reading_lists/src/presentation/bloc/shelf_preview_bloc.dart'
    as _i52;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i52.ShelfPreviewBloc, _i770.Shelf, dynamic>(
      (shelf, _) => _i52.ShelfPreviewBloc(
        shelf,
        gh<_i37.LibraryReadingListsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i906.LibraryReadingListsApi>(
      () => _i906.LibraryReadingListsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i395.LibraryReadingListsRepository>(
      () => _i395.LibraryReadingListsRepository(
        gh<_i906.LibraryReadingListsApi>(),
      ),
    );
    gh.factory<_i994.LibraryReadingListsBloc>(
      () => _i994.LibraryReadingListsBloc(
        gh<_i395.LibraryReadingListsRepository>(),
        gh<_i551.FeatureFlowController<_i485.LibraryReadingListsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
