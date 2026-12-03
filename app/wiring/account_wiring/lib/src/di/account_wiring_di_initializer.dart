import 'dart:async';

import 'package:account_wiring/src/di/di_initializer.dart';
import 'package:account_wiring/src/routes/account_generated_targets.dart';
import 'package:account_wiring/src/routes/route_targets.dart';
import 'package:account_wiring/src/routes/route_targets_impl.dart';
import 'package:auth_signin/auth_signin.dart';
import 'package:developer_feature_flags/developer_feature_flags.dart'
    as developer_feature_flags;
import 'package:developer_menu/developer_menu.dart' as developer_menu;
import 'package:developer_network_inspector/developer_network_inspector.dart'
    as developer_network_inspector;
import 'package:get_it/get_it.dart';
import 'package:mc_di/mc_di.dart';
import 'package:profile_achievements/profile_achievements.dart'
    as profile_achievements;
import 'package:profile_avatar_picker/profile_avatar_picker.dart'
    as profile_avatar_picker;
import 'package:profile_overview/profile_overview.dart' as profile_overview;
import 'package:settings_accessibility/settings_accessibility.dart'
    as settings_accessibility;
import 'package:settings_appearance/settings_appearance.dart';
import 'package:settings_home/settings_home.dart';
import 'package:settings_language/settings_language.dart' as settings_language;
import 'package:settings_notifications/settings_notifications.dart'
    as settings_notifications;
import 'package:settings_privacy/settings_privacy.dart' as settings_privacy;

/// The account group's root registrations: the navigator implementations
/// (injectable) and the route targets the typed routes resolve (by hand,
/// R15). Needs `RouterDIInitializer`, the session and api auth before it in
/// the root list; a navigator reaches the router only when first used.
class AccountWiringDIInitializer extends McDIInitializer {
  const AccountWiringDIInitializer() : super(_init);

  static FutureOr<void> _init(GetIt getIt, String? environment) async {
    await const AccountNavigatorsDIInitializer().init(getIt);
    getIt.registerLazySingleton<AccountRouteTargets>(
      () => AccountRouteTargetsImpl(
        settingsHome: getIt<SettingsHomeNavigator>(),
        settingsAppearance: getIt<SettingsAppearanceNavigator>(),
        authSignIn: getIt<AuthSignInNavigator>(),
      ),
    );
    getIt.registerLazySingleton<AccountGeneratedRouteTargets>(
      () => AccountGeneratedRouteTargetsImpl(
        developerFeatureFlags:
            getIt<developer_feature_flags.DeveloperFeatureFlagsNavigator>(),
        developerMenu: getIt<developer_menu.DeveloperMenuNavigator>(),
        developerNetworkInspector:
            getIt<
              developer_network_inspector.DeveloperNetworkInspectorNavigator
            >(),
        profileAchievements:
            getIt<profile_achievements.ProfileAchievementsNavigator>(),
        profileAvatarPicker:
            getIt<profile_avatar_picker.ProfileAvatarPickerNavigator>(),
        profileOverview: getIt<profile_overview.ProfileOverviewNavigator>(),
        settingsAccessibility:
            getIt<settings_accessibility.SettingsAccessibilityNavigator>(),
        settingsLanguage: getIt<settings_language.SettingsLanguageNavigator>(),
        settingsNotifications:
            getIt<settings_notifications.SettingsNotificationsNavigator>(),
        settingsPrivacy: getIt<settings_privacy.SettingsPrivacyNavigator>(),
      ),
    );
  }
}
