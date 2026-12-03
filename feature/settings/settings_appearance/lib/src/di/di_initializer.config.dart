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
import 'package:mc_appearance/mc_appearance.dart' as _i715;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:settings_appearance/src/flow/settings_appearance_flow_state.dart'
    as _i357;
import 'package:settings_appearance/src/navigator/settings_appearance_navigator.dart'
    as _i22;
import 'package:settings_appearance/src/presentation/bloc/appearance_bloc.dart'
    as _i775;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i775.AppearanceBloc>(
      () => _i775.AppearanceBloc(
        gh<_i715.AppearanceSettings>(),
        gh<_i22.SettingsAppearanceNavigator>(),
        gh<_i551.FeatureFlowController<_i357.SettingsAppearanceFlowState>>(),
        gh<_i221.AnalyticsTracker>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
