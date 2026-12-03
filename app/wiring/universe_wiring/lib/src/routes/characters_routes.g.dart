// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'characters_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$charactersRoute];

RouteBase get $charactersRoute => GoRouteData.$route(
  path: '/characters',
  name: 'characters_list',
  hasOverriddenOnExit: false,
  factory: $CharactersRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'search',
      name: 'characters_search',
      hasOverriddenOnExit: false,
      factory: $CharactersSearchRoute._fromState,
    ),
    GoRouteData.$route(
      path: ':id',
      name: 'character_details',
      hasOverriddenOnExit: false,
      factory: $CharacterDetailsRoute._fromState,
    ),
  ],
);

mixin $CharactersRoute on GoRouteData {
  static CharactersRoute _fromState(GoRouterState state) =>
      const CharactersRoute();

  @override
  String get location => GoRouteData.$location('/characters');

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

mixin $CharactersSearchRoute on GoRouteData {
  static CharactersSearchRoute _fromState(GoRouterState state) =>
      CharactersSearchRoute(q: state.uri.queryParameters['q']);

  CharactersSearchRoute get _self => this as CharactersSearchRoute;

  @override
  String get location => GoRouteData.$location(
    '/characters/search',
    queryParams: {if (_self.q != null) 'q': _self.q},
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

mixin $CharacterDetailsRoute on GoRouteData {
  static CharacterDetailsRoute _fromState(GoRouterState state) =>
      CharacterDetailsRoute(id: int.parse(state.pathParameters['id']!));

  CharacterDetailsRoute get _self => this as CharacterDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/characters/${Uri.encodeComponent(_self.id.toString())}',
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
