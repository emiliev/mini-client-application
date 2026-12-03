// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:account_wiring/src/navigators/auth_signin_navigator_impl.dart'
    as _i380;
import 'package:account_wiring/src/navigators/developer_feature_flags_navigator_impl.dart'
    as _i502;
import 'package:account_wiring/src/navigators/developer_menu_navigator_impl.dart'
    as _i813;
import 'package:account_wiring/src/navigators/developer_network_inspector_navigator_impl.dart'
    as _i607;
import 'package:account_wiring/src/navigators/profile_achievements_navigator_impl.dart'
    as _i761;
import 'package:account_wiring/src/navigators/profile_avatar_picker_navigator_impl.dart'
    as _i486;
import 'package:account_wiring/src/navigators/profile_overview_navigator_impl.dart'
    as _i23;
import 'package:account_wiring/src/navigators/settings_accessibility_navigator_impl.dart'
    as _i654;
import 'package:account_wiring/src/navigators/settings_appearance_navigator_impl.dart'
    as _i579;
import 'package:account_wiring/src/navigators/settings_home_navigator_impl.dart'
    as _i710;
import 'package:account_wiring/src/navigators/settings_language_navigator_impl.dart'
    as _i499;
import 'package:account_wiring/src/navigators/settings_notifications_navigator_impl.dart'
    as _i195;
import 'package:account_wiring/src/navigators/settings_privacy_navigator_impl.dart'
    as _i748;
import 'package:app_core/app_core.dart' as _i130;
import 'package:auth_signin/auth_signin.dart' as _i98;
import 'package:developer_feature_flags/developer_feature_flags.dart' as _i55;
import 'package:developer_menu/developer_menu.dart' as _i402;
import 'package:developer_network_inspector/developer_network_inspector.dart'
    as _i584;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_api_auth/mc_api_auth.dart' as _i679;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:profile_achievements/profile_achievements.dart' as _i998;
import 'package:profile_avatar_picker/profile_avatar_picker.dart' as _i81;
import 'package:profile_overview/profile_overview.dart' as _i231;
import 'package:settings_accessibility/settings_accessibility.dart' as _i274;
import 'package:settings_appearance/settings_appearance.dart' as _i762;
import 'package:settings_home/settings_home.dart' as _i390;
import 'package:settings_language/settings_language.dart' as _i444;
import 'package:settings_notifications/settings_notifications.dart' as _i389;
import 'package:settings_privacy/settings_privacy.dart' as _i783;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i98.AuthSignInNavigator>(
      () => const _i380.AuthSignInNavigatorImpl(),
    );
    gh.lazySingleton<_i390.SettingsHomeNavigator>(
      () => _i710.SettingsHomeNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
        gh<_i679.AuthApi>(),
      ),
    );
    gh.lazySingleton<_i998.ProfileAchievementsNavigator>(
      () => _i761.ProfileAchievementsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i584.DeveloperNetworkInspectorNavigator>(
      () => _i607.DeveloperNetworkInspectorNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i231.ProfileOverviewNavigator>(
      () => _i23.ProfileOverviewNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i402.DeveloperMenuNavigator>(
      () => _i813.DeveloperMenuNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i444.SettingsLanguageNavigator>(
      () => _i499.SettingsLanguageNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i762.SettingsAppearanceNavigator>(
      () => _i579.SettingsAppearanceNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i81.ProfileAvatarPickerNavigator>(
      () => _i486.ProfileAvatarPickerNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i389.SettingsNotificationsNavigator>(
      () => _i195.SettingsNotificationsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i783.SettingsPrivacyNavigator>(
      () => _i748.SettingsPrivacyNavigatorImpl(gh<_i130.RouterRef>()),
    );
    gh.lazySingleton<_i274.SettingsAccessibilityNavigator>(
      () => _i654.SettingsAccessibilityNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    gh.lazySingleton<_i55.DeveloperFeatureFlagsNavigator>(
      () => _i502.DeveloperFeatureFlagsNavigatorImpl(gh<_i130.RouterRef>()),
    );
    return this;
  }
}
