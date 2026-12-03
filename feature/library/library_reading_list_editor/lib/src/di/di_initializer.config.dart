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
import 'package:library_reading_list_editor/src/domain/api/reading_list_editor_api.dart'
    as _i523;
import 'package:library_reading_list_editor/src/domain/repository/reading_list_editor_repository.dart'
    as _i778;
import 'package:library_reading_list_editor/src/flow/reading_list_editor_flow_state.dart'
    as _i989;
import 'package:library_reading_list_editor/src/navigator/reading_list_editor_navigator.dart'
    as _i214;
import 'package:library_reading_list_editor/src/presentation/bloc/comic_picker_bloc.dart'
    as _i1000;
import 'package:library_reading_list_editor/src/presentation/bloc/reading_list_editor_bloc.dart'
    as _i1062;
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
    gh.factory<_i523.ReadingListEditorApi>(
      () => _i523.ReadingListEditorApi(gh<_i361.Dio>()),
    );
    gh.factory<_i778.ReadingListEditorRepository>(
      () => _i778.ReadingListEditorRepository(gh<_i523.ReadingListEditorApi>()),
    );
    gh.factory<_i1000.ComicPickerBloc>(
      () => _i1000.ComicPickerBloc(
        gh<_i778.ReadingListEditorRepository>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.lazySingleton<_i1062.ReadingListEditorBloc>(
      () => _i1062.ReadingListEditorBloc(
        gh<_i778.ReadingListEditorRepository>(),
        gh<_i551.FeatureFlowController<_i989.ReadingListEditorFlowState>>(),
        gh<_i214.ReadingListEditorNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
      dispose: (i) => i.close(),
    );
    return this;
  }
}
