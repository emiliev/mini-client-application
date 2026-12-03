// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';
import 'package:universe_wiring/src/routes/universe_generated_targets.dart';

part 'universe_generated_routes.g.dart';

/// The universe group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get universeGeneratedRoutes => $appRoutes;

/// `/characters-appearances`: characters_appearances's flow (generated).
@TypedGoRoute<CharactersAppearancesRoute>(
  path: '/characters-appearances',
  name: 'characters_appearances',
)
class CharactersAppearancesRoute extends GoRouteData
    with $CharactersAppearancesRoute {
  const CharactersAppearancesRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().charactersAppearances();
}

/// `/characters-powers/:id`: characters_powers's flow (generated).
@TypedGoRoute<CharactersPowersRoute>(
  path: '/characters-powers/:id',
  name: 'characters_powers',
)
class CharactersPowersRoute extends GoRouteData with $CharactersPowersRoute {
  const CharactersPowersRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().charactersPowers(id);
}

/// `/characters-timeline/:id`: characters_timeline's flow (generated).
@TypedGoRoute<CharactersTimelineRoute>(
  path: '/characters-timeline/:id',
  name: 'characters_timeline',
)
class CharactersTimelineRoute extends GoRouteData
    with $CharactersTimelineRoute {
  const CharactersTimelineRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().charactersTimeline(id);
}

/// `/locations-details/:id`: locations_details's flow (generated).
@TypedGoRoute<LocationsDetailsRoute>(
  path: '/locations-details/:id',
  name: 'locations_details',
)
class LocationsDetailsRoute extends GoRouteData with $LocationsDetailsRoute {
  const LocationsDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().locationsDetails(id);
}

/// `/locations-list`: locations_list's flow (generated).
@TypedGoRoute<LocationsListRoute>(
  path: '/locations-list',
  name: 'locations_list',
)
class LocationsListRoute extends GoRouteData with $LocationsListRoute {
  const LocationsListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().locationsList();
}

/// `/me/teams-builder`: teams_builder's flow (generated).
@TypedGoRoute<TeamsBuilderRoute>(
  path: '/me/teams-builder',
  name: 'teams_builder',
)
class TeamsBuilderRoute extends GoRouteData with $TeamsBuilderRoute {
  const TeamsBuilderRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      FlowResultRoute<String>(
        extra: state.extra,
        builder: (complete) => diContainer<UniverseGeneratedRouteTargets>()
            .teamsBuilder(onComplete: complete),
      );
}

/// `/teams-details/:id`: teams_details's flow (generated).
@TypedGoRoute<TeamsDetailsRoute>(
  path: '/teams-details/:id',
  name: 'teams_details',
)
class TeamsDetailsRoute extends GoRouteData with $TeamsDetailsRoute {
  const TeamsDetailsRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().teamsDetails(id);
}

/// `/teams-list`: teams_list's flow (generated).
@TypedGoRoute<TeamsListRoute>(path: '/teams-list', name: 'teams_list')
class TeamsListRoute extends GoRouteData with $TeamsListRoute {
  const TeamsListRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().teamsList();
}

/// `/teams-roster/:id`: teams_roster's flow (generated).
@TypedGoRoute<TeamsRosterRoute>(path: '/teams-roster/:id', name: 'teams_roster')
class TeamsRosterRoute extends GoRouteData with $TeamsRosterRoute {
  const TeamsRosterRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<UniverseGeneratedRouteTargets>().teamsRoster(id);
}
