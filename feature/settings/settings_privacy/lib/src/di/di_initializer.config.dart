// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:settings_privacy/src/navigator/settings_privacy_navigator.dart'
    as _i625;
import 'package:settings_privacy/src/presentation/bloc/settings_privacy_bloc.dart'
    as _i605;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i605.SettingsPrivacyBloc>(
      () => _i605.SettingsPrivacyBloc(
        gh<_i625.SettingsPrivacyNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
