// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/di/di_initializer.dart';
import 'package:community_leaderboard/src/di/flow_scope.dart';
import 'package:community_leaderboard/src/flow/community_leaderboard_flow_state.dart';
import 'package:community_leaderboard/src/l10n/community_leaderboard_l10n.dart';
import 'package:community_leaderboard/src/navigator/community_leaderboard_navigator.dart';
import 'package:community_leaderboard/src/presentation/page/community_leaderboard_page.dart';
import 'package:community_leaderboard/src/presentation/page/leader_preview_page.dart';
import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';

/// The feature's only entry point (R4): a paged grid of leaders whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class CommunityLeaderboardFlow extends StatelessWidget {
  const CommunityLeaderboardFlow({required this.navigator, super.key});

  final CommunityLeaderboardNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<CommunityLeaderboardFlowState>(
        flowInitializer: const CommunityLeaderboardDIInitializer(),
        rootImports: communityLeaderboardRootImports,
        provide: (scope) =>
            scope.registerSingleton<CommunityLeaderboardNavigator>(navigator),
        localizationsDelegates: const [CommunityLeaderboardL10n.delegate],
        state: const CommunityLeaderboardFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: CommunityLeaderboardPage()),
          if (state.preview case final leader?)
            McFlowPage(
              name: 'preview',
              arguments: leader.id,
              child: LeaderPreviewPage(
                key: ValueKey(leader.id),
                leader: leader,
              ),
            ),
        ],
      );
}
