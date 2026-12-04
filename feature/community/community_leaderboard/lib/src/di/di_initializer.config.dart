// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:community_leaderboard/src/domain/api/community_leaderboard_api.dart'
    as _i976;
import 'package:community_leaderboard/src/domain/model/leader.dart' as _i599;
import 'package:community_leaderboard/src/domain/repository/community_leaderboard_repository.dart'
    as _i850;
import 'package:community_leaderboard/src/flow/community_leaderboard_flow_state.dart'
    as _i88;
import 'package:community_leaderboard/src/navigator/community_leaderboard_navigator.dart'
    as _i542;
import 'package:community_leaderboard/src/presentation/bloc/community_leaderboard_bloc.dart'
    as _i973;
import 'package:community_leaderboard/src/presentation/bloc/leader_preview_bloc.dart'
    as _i1009;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:mc_bloc_kit/mc_bloc_kit.dart' as _i551;
import 'package:mc_monitoring/mc_monitoring.dart' as _i221;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i976.CommunityLeaderboardApi>(
      () => _i976.CommunityLeaderboardApi(gh<_i361.Dio>()),
    );
    gh.factoryParam<_i1009.LeaderPreviewBloc, _i599.Leader, dynamic>(
      (leader, _) => _i1009.LeaderPreviewBloc(
        leader,
        gh<_i542.CommunityLeaderboardNavigator>(),
        gh<_i221.Monitoring>(),
      ),
    );
    gh.factory<_i850.CommunityLeaderboardRepository>(
      () => _i850.CommunityLeaderboardRepository(
        gh<_i976.CommunityLeaderboardApi>(),
      ),
    );
    gh.factory<_i973.CommunityLeaderboardBloc>(
      () => _i973.CommunityLeaderboardBloc(
        gh<_i850.CommunityLeaderboardRepository>(),
        gh<_i551.FeatureFlowController<_i88.CommunityLeaderboardFlowState>>(),
        gh<_i221.Monitoring>(),
      ),
    );
    return this;
  }
}
