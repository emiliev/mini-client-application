// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:developer_menu/src/navigator/developer_menu_navigator.dart'
    as _i623;
import 'package:developer_menu/src/presentation/bloc/developer_menu_bloc.dart'
    as _i961;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i961.DeveloperMenuBloc>(
      () => _i961.DeveloperMenuBloc(
        gh<_i623.DeveloperMenuNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
