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
import 'package:help_center/src/di/di_module.dart' as _i144;
import 'package:help_center/src/domain/api/help_center_api.dart' as _i431;
import 'package:help_center/src/domain/repository/help_center_repository.dart'
    as _i58;
import 'package:help_center/src/flow/help_center_flow_state.dart' as _i951;
import 'package:help_center/src/navigator/help_center_navigator.dart' as _i473;
import 'package:help_center/src/presentation/bloc/help_center_bloc.dart'
    as _i867;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:mc_paging/mc_paging.dart' as _i470;
import 'package:mc_storage/mc_storage.dart' as _i819;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final helpCenterModule = _$HelpCenterModule();
    gh.lazySingleton<_i470.SearchHistory>(
      () => helpCenterModule.searchHistory(gh<_i819.FileStore>()),
    );
    gh.factory<_i431.HelpCenterApi>(() => _i431.HelpCenterApi(gh<_i361.Dio>()));
    gh.factory<_i58.HelpCenterRepository>(
      () => _i58.HelpCenterRepository(gh<_i431.HelpCenterApi>()),
    );
    gh.factory<_i867.HelpCenterBloc>(
      () => _i867.HelpCenterBloc(
        gh<_i58.HelpCenterRepository>(),
        gh<_i470.SearchHistory>(),
        gh<_i551.FeatureFlowController<_i951.HelpCenterFlowState>>(),
        gh<_i473.HelpCenterNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}

class _$HelpCenterModule extends _i144.HelpCenterModule {}
