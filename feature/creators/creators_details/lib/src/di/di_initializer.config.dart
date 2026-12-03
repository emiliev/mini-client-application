// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:creators_details/src/domain/api/creators_details_api.dart'
    as _i593;
import 'package:creators_details/src/domain/repository/creators_details_repository.dart'
    as _i370;
import 'package:creators_details/src/flow/creators_details_flow_state.dart'
    as _i287;
import 'package:creators_details/src/navigator/creators_details_navigator.dart'
    as _i642;
import 'package:creators_details/src/presentation/bloc/creator_details_bloc.dart'
    as _i424;
import 'package:creators_details/src/presentation/bloc/creator_favourite_bloc.dart'
    as _i15;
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
    gh.factory<_i593.CreatorsDetailsApi>(
      () => _i593.CreatorsDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i370.CreatorsDetailsRepository>(
      () => _i370.CreatorsDetailsRepository(gh<_i593.CreatorsDetailsApi>()),
    );
    gh.factory<_i15.CreatorFavouriteBloc>(
      () => _i15.CreatorFavouriteBloc(
        gh<_i370.CreatorsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i287.CreatorsDetailsFlowState>>(),
        gh<_i642.CreatorsDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i424.CreatorDetailsBloc>(
      () => _i424.CreatorDetailsBloc(
        gh<_i370.CreatorsDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i287.CreatorsDetailsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
