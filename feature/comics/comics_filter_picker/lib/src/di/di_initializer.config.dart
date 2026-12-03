// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_filter_picker/src/domain/repository/comics_filter_picker_repository.dart'
    as _i527;
import 'package:comics_filter_picker/src/flow/comics_filter_picker_flow_state.dart'
    as _i390;
import 'package:comics_filter_picker/src/presentation/bloc/comics_filter_picker_bloc.dart'
    as _i960;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i527.ComicsFilterPickerRepository>(
      () => _i527.ComicsFilterPickerRepository(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i960.ComicsFilterPickerBloc>(
      () => _i960.ComicsFilterPickerBloc(
        gh<_i527.ComicsFilterPickerRepository>(),
        gh<_i551.FeatureFlowController<_i390.ComicsFilterPickerFlowState>>(),
        gh<_i884.SessionReader>(),
        gh<_i221.Monitoring>(),
      ),
      dispose: (i) => i.close(),
    );
    return this;
  }
}
