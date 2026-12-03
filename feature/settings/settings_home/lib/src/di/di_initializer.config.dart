// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_appearance/mc_appearance.dart' as _i715;
import 'package:mc_config/mc_config.dart' as _i710;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_session/mc_session.dart' as _i884;
import 'package:settings_home/src/domain/account_profile_reader.dart' as _i23;
import 'package:settings_home/src/navigator/settings_home_navigator.dart'
    as _i386;
import 'package:settings_home/src/presentation/bloc/settings_home_bloc.dart'
    as _i893;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i23.AccountProfileReader>(
      () => _i23.AccountProfileReader(gh<_i361.Dio>()),
    );
    gh.factory<_i893.SettingsHomeBloc>(
      () => _i893.SettingsHomeBloc(
        gh<_i884.SessionReader>(),
        gh<_i715.AppearanceReader>(),
        gh<_i23.AccountProfileReader>(),
        gh<_i386.SettingsHomeNavigator>(),
        gh<_i710.AppConfig>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
