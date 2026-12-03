// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:comics_details/src/domain/api/comics_details_api.dart' as _i11;
import 'package:comics_details/src/domain/repository/comics_details_repository.dart'
    as _i147;
import 'package:comics_details/src/flow/comics_details_flow_state.dart' as _i55;
import 'package:comics_details/src/navigator/comics_details_navigator.dart'
    as _i910;
import 'package:comics_details/src/presentation/bloc/comic_details_bloc.dart'
    as _i118;
import 'package:comics_details/src/presentation/bloc/comic_favourite_bloc.dart'
    as _i300;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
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
    gh.factory<_i11.ComicsDetailsApi>(
      () => _i11.ComicsDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i147.ComicsDetailsRepository>(
      () => _i147.ComicsDetailsRepository(gh<_i11.ComicsDetailsApi>()),
    );
    gh.factory<_i118.ComicDetailsBloc>(
      () => _i118.ComicDetailsBloc(
        gh<_i147.ComicsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i55.ComicsDetailsFlowState>>(),
        gh<_i910.ComicsDetailsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i300.ComicFavouriteBloc>(
      () => _i300.ComicFavouriteBloc(
        gh<_i147.ComicsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i55.ComicsDetailsFlowState>>(),
        gh<_i910.ComicsDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
