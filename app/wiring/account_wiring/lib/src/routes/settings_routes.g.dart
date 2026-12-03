// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$settingsHomeRoute];

RouteBase get $settingsHomeRoute => GoRouteData.$route(
  path: '/settings',
  name: 'settings_home',
  hasOverriddenOnExit: false,
  factory: $SettingsHomeRoute._fromState,
  routes: [
    GoRouteData.$route(
      path: 'appearance',
      name: 'settings_appearance',
      hasOverriddenOnExit: false,
      factory: $SettingsAppearanceRoute._fromState,
    ),
  ],
);

mixin $SettingsHomeRoute on GoRouteData {
  static SettingsHomeRoute _fromState(GoRouterState state) =>
      const SettingsHomeRoute();

  @override
  String get location => GoRouteData.$location('/settings');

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

mixin $SettingsAppearanceRoute on GoRouteData {
  static SettingsAppearanceRoute _fromState(GoRouterState state) =>
      const SettingsAppearanceRoute();

  @override
  String get location => GoRouteData.$location('/settings/appearance');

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
