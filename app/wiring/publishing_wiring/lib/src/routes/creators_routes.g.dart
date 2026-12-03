// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'creators_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$creatorDetailsRoute];

RouteBase get $creatorDetailsRoute => GoRouteData.$route(
  path: '/creators/:id',
  name: 'creator_details',
  hasOverriddenOnExit: false,
  factory: $CreatorDetailsRoute._fromState,
);

mixin $CreatorDetailsRoute on GoRouteData {
  static CreatorDetailsRoute _fromState(GoRouterState state) =>
      CreatorDetailsRoute(id: int.parse(state.pathParameters['id']!));

  CreatorDetailsRoute get _self => this as CreatorDetailsRoute;

  @override
  String get location => GoRouteData.$location(
    '/creators/${Uri.encodeComponent(_self.id.toString())}',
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
