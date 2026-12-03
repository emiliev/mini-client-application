// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comics_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$comicDetailsRoute];

RouteBase get $comicDetailsRoute => GoRouteData.$route(
  path: '/comics/:id',
  name: 'comics_details',
  hasOverriddenOnExit: false,
  factory: $ComicDetailsRoute._fromState,
);

mixin $ComicDetailsRoute on GoRouteData {
  static ComicDetailsRoute _fromState(GoRouterState state) =>
      ComicDetailsRoute(id: int.parse(state.pathParameters['id']!));

  ComicDetailsRoute get _self => this as ComicDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/comics/${Uri.encodeComponent(_self.id.toString())}',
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
