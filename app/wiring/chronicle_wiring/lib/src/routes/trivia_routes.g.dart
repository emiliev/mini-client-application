// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trivia_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$triviaRoute];

RouteBase get $triviaRoute => GoRouteData.$route(
  path: '/trivia',
  name: 'trivia_setup',
  hasOverriddenOnExit: false,
  factory: $TriviaRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'play',
      name: 'trivia_play',
      hasOverriddenOnExit: false,
      factory: $TriviaPlayRoute._fromState,
    ),
  ],
);

mixin $TriviaRoute on GoRouteData {
  static TriviaRoute _fromState(GoRouterState state) => const TriviaRoute();

  @override
  String get location => GoRouteData.$location('/trivia');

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

mixin $TriviaPlayRoute on GoRouteData {
  static TriviaPlayRoute _fromState(GoRouterState state) => TriviaPlayRoute(
    category: state.uri.queryParameters['category'],
    difficulty: state.uri.queryParameters['difficulty'],
    seed: _$convertMapValue('seed', state.uri.queryParameters, int.tryParse),
  );

  TriviaPlayRoute get _self => this as TriviaPlayRoute;

  @override
  String get location => GoRouteData.$location(
    '/trivia/play',
    queryParams: {
      if (_self.category != null) 'category': _self.category,
      if (_self.difficulty != null) 'difficulty': _self.difficulty,
      if (_self.seed != null) 'seed': _self.seed!.toString(),
    },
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

T? _$convertMapValue<T>(
  String key,
  Map<String, String> map,
  T? Function(String) converter,
) {
  final value = map[key];
  return value == null ? null : converter(value);
}
