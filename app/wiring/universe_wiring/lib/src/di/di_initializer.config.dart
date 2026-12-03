// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:characters_appearances/characters_appearances.dart' as _i462;
import 'package:characters_details/characters_details.dart' as _i582;
import 'package:characters_list/characters_list.dart' as _i576;
import 'package:characters_powers/characters_powers.dart' as _i544;
import 'package:characters_search/characters_search.dart' as _i1034;
import 'package:characters_timeline/characters_timeline.dart' as _i601;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:locations_details/locations_details.dart' as _i875;
import 'package:locations_list/locations_list.dart' as _i637;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:teams_builder/teams_builder.dart' as _i166;
import 'package:teams_details/teams_details.dart' as _i508;
import 'package:teams_list/teams_list.dart' as _i72;
import 'package:teams_roster/teams_roster.dart' as _i607;
import 'package:universe_wiring/src/navigators/character_details_navigator_impl.dart'
    as _i577;
import 'package:universe_wiring/src/navigators/characters_appearances_navigator_impl.dart'
    as _i769;
import 'package:universe_wiring/src/navigators/characters_list_navigator_impl.dart'
    as _i668;
import 'package:universe_wiring/src/navigators/characters_powers_navigator_impl.dart'
    as _i638;
import 'package:universe_wiring/src/navigators/characters_search_navigator_impl.dart'
    as _i887;
import 'package:universe_wiring/src/navigators/characters_timeline_navigator_impl.dart'
    as _i175;
import 'package:universe_wiring/src/navigators/locations_details_navigator_impl.dart'
    as _i27;
import 'package:universe_wiring/src/navigators/locations_list_navigator_impl.dart'
    as _i616;
import 'package:universe_wiring/src/navigators/teams_builder_navigator_impl.dart'
    as _i775;
import 'package:universe_wiring/src/navigators/teams_details_navigator_impl.dart'
    as _i9;
import 'package:universe_wiring/src/navigators/teams_list_navigator_impl.dart'
    as _i247;
import 'package:universe_wiring/src/navigators/teams_roster_navigator_impl.dart'
    as _i449;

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
    gh.lazySingleton<_i72.TeamsListNavigator>(
      () => _i247.TeamsListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i544.CharactersPowersNavigator>(
      () => _i638.CharactersPowersNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i166.TeamsBuilderNavigator>(
      () => _i775.TeamsBuilderNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i637.LocationsListNavigator>(
      () => _i616.LocationsListNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i582.CharacterDetailsNavigator>(
      () => _i577.CharacterDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i607.TeamsRosterNavigator>(
      () => _i449.TeamsRosterNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i508.TeamsDetailsNavigator>(
      () => _i9.TeamsDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i875.LocationsDetailsNavigator>(
      () => _i27.LocationsDetailsNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i601.CharactersTimelineNavigator>(
      () => _i175.CharactersTimelineNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i462.CharactersAppearancesNavigator>(
      () => _i769.CharactersAppearancesNavigatorImpl(gh<_i130.RouterRef>()),
    );
    return this;
  }
}
