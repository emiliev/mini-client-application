// Written by `mcgen wire` from every spec and package (T-0074); never edit
// it by hand. Regenerate it: `mcgen wire`.

import 'package:developer_feature_flags/developer_feature_flags.dart'
    as developer_feature_flags;
import 'package:developer_menu/developer_menu.dart' as developer_menu;
import 'package:developer_network_inspector/developer_network_inspector.dart'
    as developer_network_inspector;
import 'package:profile_achievements/profile_achievements.dart'
    as profile_achievements;
import 'package:profile_avatar_picker/profile_avatar_picker.dart'
    as profile_avatar_picker;
import 'package:profile_overview/profile_overview.dart' as profile_overview;
import 'package:settings_accessibility/settings_accessibility.dart'
    as settings_accessibility;
import 'package:settings_language/settings_language.dart' as settings_language;
import 'package:settings_notifications/settings_notifications.dart'
    as settings_notifications;
import 'package:settings_privacy/settings_privacy.dart' as settings_privacy;

/// What the account group's generated routes build (R15, T-0079): one
/// member per generated flow.
abstract interface class AccountGeneratedRouteTargets {
  /// developer_feature_flags: `/developer-feature-flags`.
  developer_feature_flags.DeveloperFeatureFlagsFlow developerFeatureFlags();

  /// developer_menu: `/developer-menu`.
  developer_menu.DeveloperMenuFlow developerMenu();

  /// developer_network_inspector: `/developer-network-inspector`.
  developer_network_inspector.DeveloperNetworkInspectorFlow
  developerNetworkInspector();

  /// profile_achievements: `/profile-achievements`.
  profile_achievements.ProfileAchievementsFlow profileAchievements();

  /// profile_avatar_picker: `/profile-avatar-picker/:id`.
  profile_avatar_picker.ProfileAvatarPickerFlow profileAvatarPicker(int id);

  /// profile_overview: `/profile-overview`.
  profile_overview.ProfileOverviewFlow profileOverview();

  /// settings_accessibility: `/settings-accessibility`.
  settings_accessibility.SettingsAccessibilityFlow settingsAccessibility();

  /// settings_language: `/settings-language`.
  settings_language.SettingsLanguageFlow settingsLanguage();

  /// settings_notifications: `/settings-notifications`.
  settings_notifications.SettingsNotificationsFlow settingsNotifications();

  /// settings_privacy: `/settings-privacy`.
  settings_privacy.SettingsPrivacyFlow settingsPrivacy();
}

/// Builds each generated route's flow (unannotated: no generator reads it).
class AccountGeneratedRouteTargetsImpl implements AccountGeneratedRouteTargets {
  const AccountGeneratedRouteTargetsImpl({
    required developer_feature_flags.DeveloperFeatureFlagsNavigator
    developerFeatureFlags,
    required developer_menu.DeveloperMenuNavigator developerMenu,
    required developer_network_inspector.DeveloperNetworkInspectorNavigator
    developerNetworkInspector,
    required profile_achievements.ProfileAchievementsNavigator
    profileAchievements,
    required profile_avatar_picker.ProfileAvatarPickerNavigator
    profileAvatarPicker,
    required profile_overview.ProfileOverviewNavigator profileOverview,
    required settings_accessibility.SettingsAccessibilityNavigator
    settingsAccessibility,
    required settings_language.SettingsLanguageNavigator settingsLanguage,
    required settings_notifications.SettingsNotificationsNavigator
    settingsNotifications,
    required settings_privacy.SettingsPrivacyNavigator settingsPrivacy,
  }) : _developerFeatureFlags = developerFeatureFlags,
       _developerMenu = developerMenu,
       _developerNetworkInspector = developerNetworkInspector,
       _profileAchievements = profileAchievements,
       _profileAvatarPicker = profileAvatarPicker,
       _profileOverview = profileOverview,
       _settingsAccessibility = settingsAccessibility,
       _settingsLanguage = settingsLanguage,
       _settingsNotifications = settingsNotifications,
       _settingsPrivacy = settingsPrivacy;

  final developer_feature_flags.DeveloperFeatureFlagsNavigator
  _developerFeatureFlags;
  final developer_menu.DeveloperMenuNavigator _developerMenu;
  final developer_network_inspector.DeveloperNetworkInspectorNavigator
  _developerNetworkInspector;
  final profile_achievements.ProfileAchievementsNavigator _profileAchievements;
  final profile_avatar_picker.ProfileAvatarPickerNavigator _profileAvatarPicker;
  final profile_overview.ProfileOverviewNavigator _profileOverview;
  final settings_accessibility.SettingsAccessibilityNavigator
  _settingsAccessibility;
  final settings_language.SettingsLanguageNavigator _settingsLanguage;
  final settings_notifications.SettingsNotificationsNavigator
  _settingsNotifications;
  final settings_privacy.SettingsPrivacyNavigator _settingsPrivacy;

  @override
  developer_feature_flags.DeveloperFeatureFlagsFlow developerFeatureFlags() =>
      developer_feature_flags.DeveloperFeatureFlagsFlow(
        navigator: _developerFeatureFlags,
      );

  @override
  developer_menu.DeveloperMenuFlow developerMenu() =>
      developer_menu.DeveloperMenuFlow(navigator: _developerMenu);

  @override
  developer_network_inspector.DeveloperNetworkInspectorFlow
  developerNetworkInspector() =>
      developer_network_inspector.DeveloperNetworkInspectorFlow(
        navigator: _developerNetworkInspector,
      );

  @override
  profile_achievements.ProfileAchievementsFlow profileAchievements() =>
      profile_achievements.ProfileAchievementsFlow(
        navigator: _profileAchievements,
      );

  @override
  profile_avatar_picker.ProfileAvatarPickerFlow profileAvatarPicker(int id) =>
      profile_avatar_picker.ProfileAvatarPickerFlow(
        navigator: _profileAvatarPicker,
        avatarId: profile_avatar_picker.AvatarId(id),
      );

  @override
  profile_overview.ProfileOverviewFlow profileOverview() =>
      profile_overview.ProfileOverviewFlow(navigator: _profileOverview);

  @override
  settings_accessibility.SettingsAccessibilityFlow settingsAccessibility() =>
      settings_accessibility.SettingsAccessibilityFlow(
        navigator: _settingsAccessibility,
      );

  @override
  settings_language.SettingsLanguageFlow settingsLanguage() =>
      settings_language.SettingsLanguageFlow(navigator: _settingsLanguage);

  @override
  settings_notifications.SettingsNotificationsFlow settingsNotifications() =>
      settings_notifications.SettingsNotificationsFlow(
        navigator: _settingsNotifications,
      );

  @override
  settings_privacy.SettingsPrivacyFlow settingsPrivacy() =>
      settings_privacy.SettingsPrivacyFlow(navigator: _settingsPrivacy);
}
