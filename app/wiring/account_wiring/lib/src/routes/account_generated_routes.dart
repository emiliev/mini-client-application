// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:account_wiring/src/routes/account_generated_targets.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mc_di/mc_di.dart';

part 'account_generated_routes.g.dart';

/// The account group's generated flows (`mcgen wire`, T-0079): one
/// absolute route each; the app nests them under home (F-0049).
List<RouteBase> get accountGeneratedRoutes => $appRoutes;

/// `/developer-feature-flags`: developer_feature_flags's flow (generated).
@TypedGoRoute<DeveloperFeatureFlagsRoute>(
  path: '/developer-feature-flags',
  name: 'developer_feature_flags',
)
class DeveloperFeatureFlagsRoute extends GoRouteData
    with $DeveloperFeatureFlagsRoute {
  const DeveloperFeatureFlagsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().developerFeatureFlags();
}

/// `/developer-menu`: developer_menu's flow (generated).
@TypedGoRoute<DeveloperMenuRoute>(
  path: '/developer-menu',
  name: 'developer_menu',
)
class DeveloperMenuRoute extends GoRouteData with $DeveloperMenuRoute {
  const DeveloperMenuRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().developerMenu();
}

/// `/developer-network-inspector`: developer_network_inspector's flow (generated).
@TypedGoRoute<DeveloperNetworkInspectorRoute>(
  path: '/developer-network-inspector',
  name: 'developer_network_inspector',
)
class DeveloperNetworkInspectorRoute extends GoRouteData
    with $DeveloperNetworkInspectorRoute {
  const DeveloperNetworkInspectorRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().developerNetworkInspector();
}

/// `/profile-achievements`: profile_achievements's flow (generated).
@TypedGoRoute<ProfileAchievementsRoute>(
  path: '/profile-achievements',
  name: 'profile_achievements',
)
class ProfileAchievementsRoute extends GoRouteData
    with $ProfileAchievementsRoute {
  const ProfileAchievementsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().profileAchievements();
}

/// `/profile-avatar-picker/:id`: profile_avatar_picker's flow (generated).
@TypedGoRoute<ProfileAvatarPickerRoute>(
  path: '/profile-avatar-picker/:id',
  name: 'profile_avatar_picker',
)
class ProfileAvatarPickerRoute extends GoRouteData
    with $ProfileAvatarPickerRoute {
  const ProfileAvatarPickerRoute({required this.id});

  final int id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().profileAvatarPicker(id);
}

/// `/profile-overview`: profile_overview's flow (generated).
@TypedGoRoute<ProfileOverviewRoute>(
  path: '/profile-overview',
  name: 'profile_overview',
)
class ProfileOverviewRoute extends GoRouteData with $ProfileOverviewRoute {
  const ProfileOverviewRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().profileOverview();
}

/// `/settings-accessibility`: settings_accessibility's flow (generated).
@TypedGoRoute<SettingsAccessibilityRoute>(
  path: '/settings-accessibility',
  name: 'settings_accessibility',
)
class SettingsAccessibilityRoute extends GoRouteData
    with $SettingsAccessibilityRoute {
  const SettingsAccessibilityRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().settingsAccessibility();
}

/// `/settings-language`: settings_language's flow (generated).
@TypedGoRoute<SettingsLanguageRoute>(
  path: '/settings-language',
  name: 'settings_language',
)
class SettingsLanguageRoute extends GoRouteData with $SettingsLanguageRoute {
  const SettingsLanguageRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().settingsLanguage();
}

/// `/settings-notifications`: settings_notifications's flow (generated).
@TypedGoRoute<SettingsNotificationsRoute>(
  path: '/settings-notifications',
  name: 'settings_notifications',
)
class SettingsNotificationsRoute extends GoRouteData
    with $SettingsNotificationsRoute {
  const SettingsNotificationsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().settingsNotifications();
}

/// `/settings-privacy`: settings_privacy's flow (generated).
@TypedGoRoute<SettingsPrivacyRoute>(
  path: '/settings-privacy',
  name: 'settings_privacy',
)
class SettingsPrivacyRoute extends GoRouteData with $SettingsPrivacyRoute {
  const SettingsPrivacyRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      diContainer<AccountGeneratedRouteTargets>().settingsPrivacy();
}
