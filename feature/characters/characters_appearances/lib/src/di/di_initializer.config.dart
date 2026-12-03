// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:characters_appearances/src/domain/api/characters_appearances_api.dart'
    as _i328;
import 'package:characters_appearances/src/domain/model/appearance.dart'
    as _i207;
import 'package:characters_appearances/src/domain/repository/characters_appearances_repository.dart'
    as _i304;
import 'package:characters_appearances/src/flow/characters_appearances_flow_state.dart'
    as _i58;
import 'package:characters_appearances/src/navigator/characters_appearances_navigator.dart'
    as _i66;
import 'package:characters_appearances/src/presentation/bloc/appearance_preview_bloc.dart'
    as _i232;
import 'package:characters_appearances/src/presentation/bloc/characters_appearances_bloc.dart'
    as _i52;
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
    gh.factoryParam<_i232.AppearancePreviewBloc, _i207.Appearance, dynamic>(
      (appearance, _) => _i232.AppearancePreviewBloc(
        appearance,
        gh<_i66.CharactersAppearancesNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i328.CharactersAppearancesApi>(
      () => _i328.CharactersAppearancesApi(gh<_i361.Dio>()),
    );
    gh.factory<_i304.CharactersAppearancesRepository>(
      () => _i304.CharactersAppearancesRepository(
        gh<_i328.CharactersAppearancesApi>(),
      ),
    );
    gh.factory<_i52.CharactersAppearancesBloc>(
      () => _i52.CharactersAppearancesBloc(
        gh<_i304.CharactersAppearancesRepository>(),
        gh<_i551.FeatureFlowController<_i58.CharactersAppearancesFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
