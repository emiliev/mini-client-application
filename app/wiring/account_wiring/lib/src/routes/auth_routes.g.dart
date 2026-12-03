// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$signInRoute];

RouteBase get $signInRoute => GoRouteData.$route(
  path: '/auth/sign-in',
  name: 'auth_sign_in',
  hasOverriddenOnExit: false,
  factory: $SignInRoute._fromState,
);

mixin $SignInRoute on GoRouteData {
  static SignInRoute _fromState(GoRouterState state) => SignInRoute(
    from: state.uri.queryParameters['from'],
    reason: state.uri.queryParameters['reason'],
  );

  SignInRoute get _self => this as SignInRoute;

  @override
  String get location => GoRouteData.$location(
    '/auth/sign-in',
    queryParams: {
      if (_self.from != null) 'from': _self.from,
      if (_self.reason != null) 'reason': _self.reason,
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
