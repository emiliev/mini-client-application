// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:characters_list/src/domain/api/characters_list_api.dart'
    as _i102;
import 'package:characters_list/src/domain/model/character.dart' as _i1020;
import 'package:characters_list/src/domain/repository/characters_list_repository.dart'
    as _i522;
import 'package:characters_list/src/flow/characters_list_flow_state.dart'
    as _i861;
import 'package:characters_list/src/navigator/characters_list_navigator.dart'
    as _i348;
import 'package:characters_list/src/presentation/bloc/character_preview_bloc.dart'
    as _i757;
import 'package:characters_list/src/presentation/bloc/characters_list_bloc.dart'
    as _i964;
import 'package:characters_list/src/presentation/bloc/related_comics_bloc.dart'
    as _i452;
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
    gh.factory<_i102.CharactersListApi>(
      () => _i102.CharactersListApi(gh<_i361.Dio>()),
    );
    gh.factory<_i522.CharactersListRepository>(
      () => _i522.CharactersListRepository(gh<_i102.CharactersListApi>()),
    );
    gh.factory<_i964.CharactersListBloc>(
      () => _i964.CharactersListBloc(
        gh<_i522.CharactersListRepository>(),
        gh<_i551.FeatureFlowController<_i861.CharactersListFlowState>>(),
        gh<_i348.CharactersListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i452.RelatedComicsBloc, _i1020.Character, dynamic>(
      (character, _) => _i452.RelatedComicsBloc(
        character,
        gh<_i522.CharactersListRepository>(),
        gh<_i348.CharactersListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factoryParam<_i757.CharacterPreviewBloc, _i1020.Character, dynamic>(
      (character, _) => _i757.CharacterPreviewBloc(
        character,
        gh<_i348.CharactersListNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
