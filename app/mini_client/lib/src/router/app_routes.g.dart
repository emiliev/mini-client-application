// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$homeRoute];

RouteBase get $homeRoute => GoRouteData.$route(
  path: '/',
  name: 'home',
  hasOverriddenOnExit: false,
  factory: $HomeRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'placeholder/:id',
      name: 'placeholder_detail',
      hasOverriddenOnExit: false,
      factory: $PlaceholderRoute._fromState,
    ),
  ],
);

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/');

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

mixin $PlaceholderRoute on GoRouteData {
  static PlaceholderRoute _fromState(GoRouterState state) => PlaceholderRoute(
    id: int.parse(state.pathParameters['id']!),
    label: state.uri.queryParameters['label'],
  );

  PlaceholderRoute get _self => this as PlaceholderRoute;

  @override
  String get location => GoRouteData.$location(
    '/placeholder/${Uri.encodeComponent(_self.id.toString())}',
    queryParams: {if (_self.label != null) 'label': _self.label},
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
