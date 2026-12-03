// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_release_calendar/src/domain/api/comics_release_calendar_api.dart'
    as _i283;
import 'package:comics_release_calendar/src/domain/model/release.dart'
    as _i1023;
import 'package:comics_release_calendar/src/domain/repository/comics_release_calendar_repository.dart'
    as _i33;
import 'package:comics_release_calendar/src/flow/comics_release_calendar_flow_state.dart'
    as _i876;
import 'package:comics_release_calendar/src/navigator/comics_release_calendar_navigator.dart'
    as _i476;
import 'package:comics_release_calendar/src/presentation/bloc/comics_release_calendar_bloc.dart'
    as _i1017;
import 'package:comics_release_calendar/src/presentation/bloc/release_preview_bloc.dart'
    as _i384;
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
    gh.factory<_i283.ComicsReleaseCalendarApi>(
      () => _i283.ComicsReleaseCalendarApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i384.ReleasePreviewBloc, _i1023.Release, dynamic>(
      (release, _) => _i384.ReleasePreviewBloc(
        release,
        gh<_i476.ComicsReleaseCalendarNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i33.ComicsReleaseCalendarRepository>(
      () => _i33.ComicsReleaseCalendarRepository(
        gh<_i283.ComicsReleaseCalendarApi>(),
      ),
    );
    gh.factory<_i1017.ComicsReleaseCalendarBloc>(
      () => _i1017.ComicsReleaseCalendarBloc(
        gh<_i33.ComicsReleaseCalendarRepository>(),
        gh<_i551.FeatureFlowController<_i876.ComicsReleaseCalendarFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
