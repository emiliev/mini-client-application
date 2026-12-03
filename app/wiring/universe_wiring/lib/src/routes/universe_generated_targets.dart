// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:characters_appearances/characters_appearances.dart'
    as characters_appearances;
import 'package:characters_powers/characters_powers.dart' as characters_powers;
import 'package:characters_timeline/characters_timeline.dart'
    as characters_timeline;
import 'package:flutter/foundation.dart';
import 'package:locations_details/locations_details.dart' as locations_details;
import 'package:locations_list/locations_list.dart' as locations_list;
import 'package:teams_builder/teams_builder.dart' as teams_builder;
import 'package:teams_details/teams_details.dart' as teams_details;
import 'package:teams_list/teams_list.dart' as teams_list;
import 'package:teams_roster/teams_roster.dart' as teams_roster;

/// What the universe group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class UniverseGeneratedRouteTargets {
  /// characters_appearances: `/characters-appearances`.
  characters_appearances.CharactersAppearancesFlow charactersAppearances();

  /// characters_powers: `/characters-powers/:id`.
  characters_powers.CharactersPowersFlow charactersPowers(int id);

  /// characters_timeline: `/characters-timeline/:id`.
  characters_timeline.CharactersTimelineFlow charactersTimeline(int id);

  /// locations_details: `/locations-details/:id`.
  locations_details.LocationsDetailsFlow locationsDetails(int id);

  /// locations_list: `/locations-list`.
  locations_list.LocationsListFlow locationsList();

  /// teams_builder: `/me/teams-builder`.
  teams_builder.TeamsBuilderFlow teamsBuilder({
    required ValueChanged<String?> onComplete,
  });

  /// teams_details: `/teams-details/:id`.
  teams_details.TeamsDetailsFlow teamsDetails(int id);

  /// teams_list: `/teams-list`.
  teams_list.TeamsListFlow teamsList();

  /// teams_roster: `/teams-roster/:id`.
  teams_roster.TeamsRosterFlow teamsRoster(int id);
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class UniverseGeneratedRouteTargetsImpl
    implements UniverseGeneratedRouteTargets {
  const UniverseGeneratedRouteTargetsImpl({
    required characters_appearances.CharactersAppearancesNavigator
    charactersAppearances,
    required characters_powers.CharactersPowersNavigator charactersPowers,
    required characters_timeline.CharactersTimelineNavigator charactersTimeline,
    required locations_details.LocationsDetailsNavigator locationsDetails,
    required locations_list.LocationsListNavigator locationsList,
    required teams_builder.TeamsBuilderNavigator teamsBuilder,
    required teams_details.TeamsDetailsNavigator teamsDetails,
    required teams_list.TeamsListNavigator teamsList,
    required teams_roster.TeamsRosterNavigator teamsRoster,
  }) : _charactersAppearances = charactersAppearances,
       _charactersPowers = charactersPowers,
       _charactersTimeline = charactersTimeline,
       _locationsDetails = locationsDetails,
       _locationsList = locationsList,
       _teamsBuilder = teamsBuilder,
       _teamsDetails = teamsDetails,
       _teamsList = teamsList,
       _teamsRoster = teamsRoster;

  final characters_appearances.CharactersAppearancesNavigator
  _charactersAppearances;
  final characters_powers.CharactersPowersNavigator _charactersPowers;
  final characters_timeline.CharactersTimelineNavigator _charactersTimeline;
  final locations_details.LocationsDetailsNavigator _locationsDetails;
  final locations_list.LocationsListNavigator _locationsList;
  final teams_builder.TeamsBuilderNavigator _teamsBuilder;
  final teams_details.TeamsDetailsNavigator _teamsDetails;
  final teams_list.TeamsListNavigator _teamsList;
  final teams_roster.TeamsRosterNavigator _teamsRoster;

  @override
  characters_appearances.CharactersAppearancesFlow charactersAppearances() =>
      characters_appearances.CharactersAppearancesFlow(
        navigator: _charactersAppearances,
      );

  @override
  characters_powers.CharactersPowersFlow charactersPowers(int id) =>
      characters_powers.CharactersPowersFlow(
        navigator: _charactersPowers,
        powerId: characters_powers.PowerId(id),
      );

  @override
  characters_timeline.CharactersTimelineFlow charactersTimeline(int id) =>
      characters_timeline.CharactersTimelineFlow(
        navigator: _charactersTimeline,
        momentId: characters_timeline.MomentId(id),
      );

  @override
  locations_details.LocationsDetailsFlow locationsDetails(int id) =>
      locations_details.LocationsDetailsFlow(
        navigator: _locationsDetails,
        locationId: locations_details.LocationId(id),
      );

  @override
  locations_list.LocationsListFlow locationsList() =>
      locations_list.LocationsListFlow(navigator: _locationsList);

  @override
  teams_builder.TeamsBuilderFlow teamsBuilder({
    required ValueChanged<String?> onComplete,
  }) => teams_builder.TeamsBuilderFlow(
    navigator: _teamsBuilder,
    onComplete: (result) => onComplete(result?.value),
  );

  @override
  teams_details.TeamsDetailsFlow teamsDetails(int id) =>
      teams_details.TeamsDetailsFlow(
        navigator: _teamsDetails,
        teamId: teams_details.TeamId(id),
      );

  @override
  teams_list.TeamsListFlow teamsList() =>
      teams_list.TeamsListFlow(navigator: _teamsList);

  @override
  teams_roster.TeamsRosterFlow teamsRoster(int id) =>
      teams_roster.TeamsRosterFlow(
        navigator: _teamsRoster,
        teamId: teams_roster.TeamId(id),
      );
}
