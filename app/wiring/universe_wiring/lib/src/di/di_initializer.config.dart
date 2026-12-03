// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:characters_details/characters_details.dart' as _i582;
import 'package:characters_list/characters_list.dart' as _i576;
import 'package:characters_search/characters_search.dart' as _i1034;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:universe_wiring/src/navigators/character_details_navigator_impl.dart'
    as _i577;
import 'package:universe_wiring/src/navigators/characters_list_navigator_impl.dart'
    as _i668;
import 'package:universe_wiring/src/navigators/characters_search_navigator_impl.dart'
    as _i887;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i1034.CharactersSearchNavigator>(
      () => _i887.CharactersSearchNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i576.CharactersListNavigator>(
      () => _i668.CharactersListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i582.CharacterDetailsNavigator>(
      () => _i577.CharacterDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    return this;
  }
}
