// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_generated_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [
  $developerFeatureFlagsRoute,
  $developerMenuRoute,
  $developerNetworkInspectorRoute,
  $profileAchievementsRoute,
  $profileAvatarPickerRoute,
  $profileOverviewRoute,
  $settingsAccessibilityRoute,
  $settingsLanguageRoute,
  $settingsNotificationsRoute,
  $settingsPrivacyRoute,
];

RouteBase get $developerFeatureFlagsRoute => GoRouteData.$route(
  path: '/developer-feature-flags',
  name: 'developer_feature_flags',
  hasOverriddenOnExit: false,
  factory: $DeveloperFeatureFlagsRoute._fromState,
);

mixin $DeveloperFeatureFlagsRoute on GoRouteData {
  static DeveloperFeatureFlagsRoute _fromState(GoRouterState state) =>
      const DeveloperFeatureFlagsRoute();

  @override
  String get location => GoRouteData.$location('/developer-feature-flags');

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

RouteBase get $developerMenuRoute => GoRouteData.$route(
  path: '/developer-menu',
  name: 'developer_menu',
  hasOverriddenOnExit: false,
  factory: $DeveloperMenuRoute._fromState,
);

mixin $DeveloperMenuRoute on GoRouteData {
  static DeveloperMenuRoute _fromState(GoRouterState state) =>
      const DeveloperMenuRoute();

  @override
  String get location => GoRouteData.$location('/developer-menu');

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

RouteBase get $developerNetworkInspectorRoute => GoRouteData.$route(
  path: '/developer-network-inspector',
  name: 'developer_network_inspector',
  hasOverriddenOnExit: false,
  factory: $DeveloperNetworkInspectorRoute._fromState,
);

mixin $DeveloperNetworkInspectorRoute on GoRouteData {
  static DeveloperNetworkInspectorRoute _fromState(GoRouterState state) =>
      const DeveloperNetworkInspectorRoute();

  @override
  String get location => GoRouteData.$location('/developer-network-inspector');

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

RouteBase get $profileAchievementsRoute => GoRouteData.$route(
  path: '/profile-achievements',
  name: 'profile_achievements',
  hasOverriddenOnExit: false,
  factory: $ProfileAchievementsRoute._fromState,
);

mixin $ProfileAchievementsRoute on GoRouteData {
  static ProfileAchievementsRoute _fromState(GoRouterState state) =>
      const ProfileAchievementsRoute();

  @override
  String get location => GoRouteData.$location('/profile-achievements');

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

RouteBase get $profileAvatarPickerRoute => GoRouteData.$route(
  path: '/profile-avatar-picker/:id',
  name: 'profile_avatar_picker',
  hasOverriddenOnExit: false,
  factory: $ProfileAvatarPickerRoute._fromState,
);

mixin $ProfileAvatarPickerRoute on GoRouteData {
  static ProfileAvatarPickerRoute _fromState(GoRouterState state) =>
      ProfileAvatarPickerRoute(id: int.parse(state.pathParameters['id']!));

  ProfileAvatarPickerRoute get _self => this as ProfileAvatarPickerRoute;

  @override
  String get location => GoRouteData.$location(
    '/profile-avatar-picker/${Uri.encodeComponent(_self.id.toString())}',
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

RouteBase get $profileOverviewRoute => GoRouteData.$route(
  path: '/profile-overview',
  name: 'profile_overview',
  hasOverriddenOnExit: false,
  factory: $ProfileOverviewRoute._fromState,
);

mixin $ProfileOverviewRoute on GoRouteData {
  static ProfileOverviewRoute _fromState(GoRouterState state) =>
      const ProfileOverviewRoute();

  @override
  String get location => GoRouteData.$location('/profile-overview');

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

RouteBase get $settingsAccessibilityRoute => GoRouteData.$route(
  path: '/settings-accessibility',
  name: 'settings_accessibility',
  hasOverriddenOnExit: false,
  factory: $SettingsAccessibilityRoute._fromState,
);

mixin $SettingsAccessibilityRoute on GoRouteData {
  static SettingsAccessibilityRoute _fromState(GoRouterState state) =>
      const SettingsAccessibilityRoute();

  @override
  String get location => GoRouteData.$location('/settings-accessibility');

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

RouteBase get $settingsLanguageRoute => GoRouteData.$route(
  path: '/settings-language',
  name: 'settings_language',
  hasOverriddenOnExit: false,
  factory: $SettingsLanguageRoute._fromState,
);

mixin $SettingsLanguageRoute on GoRouteData {
  static SettingsLanguageRoute _fromState(GoRouterState state) =>
      const SettingsLanguageRoute();

  @override
  String get location => GoRouteData.$location('/settings-language');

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

RouteBase get $settingsNotificationsRoute => GoRouteData.$route(
  path: '/settings-notifications',
  name: 'settings_notifications',
  hasOverriddenOnExit: false,
  factory: $SettingsNotificationsRoute._fromState,
);

mixin $SettingsNotificationsRoute on GoRouteData {
  static SettingsNotificationsRoute _fromState(GoRouterState state) =>
      const SettingsNotificationsRoute();

  @override
  String get location => GoRouteData.$location('/settings-notifications');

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

RouteBase get $settingsPrivacyRoute => GoRouteData.$route(
  path: '/settings-privacy',
  name: 'settings_privacy',
  hasOverriddenOnExit: false,
  factory: $SettingsPrivacyRoute._fromState,
);

mixin $SettingsPrivacyRoute on GoRouteData {
  static SettingsPrivacyRoute _fromState(GoRouterState state) =>
      const SettingsPrivacyRoute();

  @override
  String get location => GoRouteData.$location('/settings-privacy');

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
