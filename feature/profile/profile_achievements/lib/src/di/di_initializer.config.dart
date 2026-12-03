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
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;
import 'package:profile_achievements/src/domain/api/profile_achievements_api.dart'
    as _i21;
import 'package:profile_achievements/src/domain/model/achievement.dart'
    as _i856;
import 'package:profile_achievements/src/domain/repository/profile_achievements_repository.dart'
    as _i915;
import 'package:profile_achievements/src/flow/profile_achievements_flow_state.dart'
    as _i579;
import 'package:profile_achievements/src/navigator/profile_achievements_navigator.dart'
    as _i942;
import 'package:profile_achievements/src/presentation/bloc/achievement_preview_bloc.dart'
    as _i760;
import 'package:profile_achievements/src/presentation/bloc/profile_achievements_bloc.dart'
    as _i342;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factoryParam<_i760.AchievementPreviewBloc, _i856.Achievement, dynamic>(
      (achievement, _) => _i760.AchievementPreviewBloc(
        achievement,
        gh<_i942.ProfileAchievementsNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i21.ProfileAchievementsApi>(
      () => _i21.ProfileAchievementsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i915.ProfileAchievementsRepository>(
      () => _i915.ProfileAchievementsRepository(
        gh<_i21.ProfileAchievementsApi>(),
      ),
    );
    gh.factory<_i342.ProfileAchievementsBloc>(
      () => _i342.ProfileAchievementsBloc(
        gh<_i915.ProfileAchievementsRepository>(),
        gh<_i551.FeatureFlowController<_i579.ProfileAchievementsFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
