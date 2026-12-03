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
import 'package:account_wiring/src/navigators/settings_appearance_navigator_impl.dart'
    as _i579;
import 'package:account_wiring/src/navigators/settings_home_navigator_impl.dart'
    as _i710;
import 'package:app_core/app_core.dart' as _i130;
import 'package:auth_signin/auth_signin.dart' as _i98;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_api_auth/mc_api_auth.dart' as _i679;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:settings_appearance/settings_appearance.dart' as _i762;
import 'package:settings_home/settings_home.dart' as _i390;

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
    gh.lazySingleton<_i762.SettingsAppearanceNavigator>(
      () => _i579.SettingsAppearanceNavigatorImpl(
        gh<_i130.RouterRef>(),
        gh<_i884.SessionReader>(),
      ),
    );
    return this;
  }
}
