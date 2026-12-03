import 'dart:async';

import 'package:characters_appearances/characters_appearances.dart'
    as characters_appearances;
import 'package:characters_details/characters_details.dart';
import 'package:characters_list/characters_list.dart';
import 'package:characters_powers/characters_powers.dart' as characters_powers;
import 'package:characters_search/characters_search.dart' as search;
import 'package:characters_timeline/characters_timeline.dart'
    as characters_timeline;
import 'package:get_it/get_it.dart';
import 'package:locations_details/locations_details.dart' as locations_details;
import 'package:locations_list/locations_list.dart' as locations_list;
import 'package:mc_di/mc_di.dart';
import 'package:teams_builder/teams_builder.dart' as teams_builder;
import 'package:teams_details/teams_details.dart' as teams_details;
import 'package:teams_list/teams_list.dart' as teams_list;
import 'package:teams_roster/teams_roster.dart' as teams_roster;
import 'package:universe_wiring/src/di/di_initializer.dart';
import 'package:universe_wiring/src/routes/route_targets.dart';
import 'package:universe_wiring/src/routes/route_targets_impl.dart';
import 'package:universe_wiring/src/routes/universe_generated_targets.dart';

/// The universe group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand, R15).
/// Needs a `GoRouter` in the root container (`RouterDIInitializer`) by the
/// time a navigator is first used.
class UniverseWiringDIInitializer extends McDIInitializer {
  const UniverseWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const UniverseNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<UniverseRouteTargets>(
      () => UniverseRouteTargetsImpl(
        charactersList: getIt<CharactersListNavigator>(),
        charactersSearch: getIt<search.CharactersSearchNavigator>(),
        characterDetails: getIt<CharacterDetailsNavigator>(),
      ),
    );
    getIt.registerLazySingleton<UniverseGeneratedRouteTargets>(
      () => UniverseGeneratedRouteTargetsImpl(
        charactersAppearances:
            getIt<characters_appearances.CharactersAppearancesNavigator>(),
        charactersPowers: getIt<characters_powers.CharactersPowersNavigator>(),
        charactersTimeline:
            getIt<characters_timeline.CharactersTimelineNavigator>(),
        locationsDetails: getIt<locations_details.LocationsDetailsNavigator>(),
        locationsList: getIt<locations_list.LocationsListNavigator>(),
        teamsBuilder: getIt<teams_builder.TeamsBuilderNavigator>(),
        teamsDetails: getIt<teams_details.TeamsDetailsNavigator>(),
        teamsList: getIt<teams_list.TeamsListNavigator>(),
        teamsRoster: getIt<teams_roster.TeamsRosterNavigator>(),
      ),
    );
  }
}
