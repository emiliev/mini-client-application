// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:characters_details/src/domain/api/characters_details_api.dart'
    as _i764;
import 'package:characters_details/src/domain/repository/characters_details_repository.dart'
    as _i834;
import 'package:characters_details/src/flow/characters_details_flow_state.dart'
    as _i916;
import 'package:characters_details/src/navigator/characters_details_navigator.dart'
    as _i89;
import 'package:characters_details/src/presentation/bloc/character_details_bloc.dart'
    as _i305;
import 'package:characters_details/src/presentation/bloc/character_favourite_bloc.dart'
    as _i436;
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
    gh.factory<_i764.CharacterDetailsApi>(
      () => _i764.CharacterDetailsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i834.CharacterDetailsRepository>(
      () => _i834.CharacterDetailsRepository(gh<_i764.CharacterDetailsApi>()),
    );
    gh.factory<_i436.CharacterFavouriteBloc>(
      () => _i436.CharacterFavouriteBloc(
        gh<_i834.CharacterDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i916.CharacterDetailsFlowState>>(),
        gh<_i89.CharacterDetailsNavigator>(),
        gh<_i884.SessionReader>(),
        gh<_i599.EventBus>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i305.CharacterDetailsBloc>(
      () => _i305.CharacterDetailsBloc(
        gh<_i834.CharacterDetailsRepository>(),
        gh<_i551.FeatureFlowController<_i916.CharacterDetailsFlowState>>(),
        gh<_i89.CharacterDetailsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
