// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:profile_achievements/src/di/di_initializer.dart';
import 'package:profile_achievements/src/di/flow_scope.dart';
import 'package:profile_achievements/src/flow/profile_achievements_flow_state.dart';
import 'package:profile_achievements/src/l10n/profile_achievements_l10n.dart';
import 'package:profile_achievements/src/navigator/profile_achievements_navigator.dart';
import 'package:profile_achievements/src/presentation/page/achievement_preview_page.dart';
import 'package:profile_achievements/src/presentation/page/profile_achievements_page.dart';

/// The feature's only entry point (R4): a paged grid of achievements whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class ProfileAchievementsFlow extends StatelessWidget {
  const ProfileAchievementsFlow({required this.navigator, super.key});

  final ProfileAchievementsNavigator navigator;

  @override
  Widget build(BuildContext context) =>
      FeatureFlow<ProfileAchievementsFlowState>(
        flowInitializer: const ProfileAchievementsDIInitializer(),
        rootImports: profileAchievementsRootImports,
        provide: (scope) =>
            scope.registerSingleton<ProfileAchievementsNavigator>(navigator),
        localizationsDelegates: const [ProfileAchievementsL10n.delegate],
        state: const ProfileAchievementsFlowState(),
        onGeneratePages: (state) => [
          const McFlowPage(name: 'list', child: ProfileAchievementsPage()),
          if (state.preview case final achievement?)
            McFlowPage(
              name: 'preview',
              arguments: achievement.id,
              child: AchievementPreviewPage(
                key: ValueKey(achievement.id),
                achievement: achievement,
              ),
            ),
        ],
      );
}
