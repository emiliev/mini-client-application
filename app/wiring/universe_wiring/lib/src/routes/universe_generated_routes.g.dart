// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'universe_generated_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $charactersAppearancesRoute,
  $charactersPowersRoute,
  $charactersTimelineRoute,
  $locationsDetailsRoute,
  $locationsListRoute,
  $teamsBuilderRoute,
  $teamsDetailsRoute,
  $teamsListRoute,
  $teamsRosterRoute,
];

RouteBase get $charactersAppearancesRoute => GoRouteData.$route(
  path: '/characters-appearances',
  name: 'characters_appearances',
  hasOverriddenOnExit: false,
  factory: $CharactersAppearancesRoute._fromState,
);

mixin $CharactersAppearancesRoute on GoRouteData {
  static CharactersAppearancesRoute _fromState(GoRouterState state) =>
      const CharactersAppearancesRoute();

  @override
  String get location => GoRouteData.$location('/characters-appearances');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $charactersPowersRoute => GoRouteData.$route(
  path: '/characters-powers/:id',
  name: 'characters_powers',
  hasOverriddenOnExit: false,
  factory: $CharactersPowersRoute._fromState,
);

mixin $CharactersPowersRoute on GoRouteData {
  static CharactersPowersRoute _fromState(GoRouterState state) =>
      CharactersPowersRoute(id: int.parse(state.pathParameters['id']!));

  CharactersPowersRoute get _self => this as CharactersPowersRoute;

  @override
  String get location => GoRouteData.$location(
    '/characters-powers/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $charactersTimelineRoute => GoRouteData.$route(
  path: '/characters-timeline/:id',
  name: 'characters_timeline',
  hasOverriddenOnExit: false,
  factory: $CharactersTimelineRoute._fromState,
);

mixin $CharactersTimelineRoute on GoRouteData {
  static CharactersTimelineRoute _fromState(GoRouterState state) =>
      CharactersTimelineRoute(id: int.parse(state.pathParameters['id']!));

  CharactersTimelineRoute get _self => this as CharactersTimelineRoute;

  @override
  String get location => GoRouteData.$location(
    '/characters-timeline/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $locationsDetailsRoute => GoRouteData.$route(
  path: '/locations-details/:id',
  name: 'locations_details',
  hasOverriddenOnExit: false,
  factory: $LocationsDetailsRoute._fromState,
);

mixin $LocationsDetailsRoute on GoRouteData {
  static LocationsDetailsRoute _fromState(GoRouterState state) =>
      LocationsDetailsRoute(id: int.parse(state.pathParameters['id']!));

  LocationsDetailsRoute get _self => this as LocationsDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/locations-details/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $locationsListRoute => GoRouteData.$route(
  path: '/locations-list',
  name: 'locations_list',
  hasOverriddenOnExit: false,
  factory: $LocationsListRoute._fromState,
);

mixin $LocationsListRoute on GoRouteData {
  static LocationsListRoute _fromState(GoRouterState state) =>
      const LocationsListRoute();

  @override
  String get location => GoRouteData.$location('/locations-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teamsBuilderRoute => GoRouteData.$route(
  path: '/me/teams-builder',
  name: 'teams_builder',
  hasOverriddenOnExit: false,
  factory: $TeamsBuilderRoute._fromState,
);

mixin $TeamsBuilderRoute on GoRouteData {
  static TeamsBuilderRoute _fromState(GoRouterState state) =>
      const TeamsBuilderRoute();

  @override
  String get location => GoRouteData.$location('/me/teams-builder');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teamsDetailsRoute => GoRouteData.$route(
  path: '/teams-details/:id',
  name: 'teams_details',
  hasOverriddenOnExit: false,
  factory: $TeamsDetailsRoute._fromState,
);

mixin $TeamsDetailsRoute on GoRouteData {
  static TeamsDetailsRoute _fromState(GoRouterState state) =>
      TeamsDetailsRoute(id: int.parse(state.pathParameters['id']!));

  TeamsDetailsRoute get _self => this as TeamsDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/teams-details/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teamsListRoute => GoRouteData.$route(
  path: '/teams-list',
  name: 'teams_list',
  hasOverriddenOnExit: false,
  factory: $TeamsListRoute._fromState,
);

mixin $TeamsListRoute on GoRouteData {
  static TeamsListRoute _fromState(GoRouterState state) =>
      const TeamsListRoute();

  @override
  String get location => GoRouteData.$location('/teams-list');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

RouteBase get $teamsRosterRoute => GoRouteData.$route(
  path: '/teams-roster/:id',
  name: 'teams_roster',
  hasOverriddenOnExit: false,
  factory: $TeamsRosterRoute._fromState,
);

mixin $TeamsRosterRoute on GoRouteData {
  static TeamsRosterRoute _fromState(GoRouterState state) =>
      TeamsRosterRoute(id: int.parse(state.pathParameters['id']!));

  TeamsRosterRoute get _self => this as TeamsRosterRoute;

  @override
  String get location => GoRouteData.$location(
    '/teams-roster/${Uri.encodeComponent(_self.id.toString())}',
  );

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
