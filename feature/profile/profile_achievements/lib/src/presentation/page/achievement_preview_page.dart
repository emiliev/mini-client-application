// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/l10n/profile_achievements_l10n.dart';
import 'package:profile_achievements/src/presentation/bloc/achievement_preview_bloc.dart';

/// Key of the preview's title (the achievement's name), for tests.
const achievementPreviewTitleKey = ValueKey<String>(
  'profile_achievements.preview.title',
);

/// Key of the preview's achievement art, for tests.
const achievementPreviewArtKey = ValueKey<String>(
  'profile_achievements.preview.art',
);

/// The in-flow preview of one achievement (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the achievement's id, so another achievement gets a new page
/// and blocs.
class AchievementPreviewPage extends StatelessWidget {
  const AchievementPreviewPage({required this.achievement, super.key});

  /// The flow state's selection.
  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          context.di<AchievementPreviewBloc>(parameter: achievement),
      child: const _AchievementPreviewContent(),
    );
  }
}

class _AchievementPreviewContent extends StatelessWidget {
  const _AchievementPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ProfileAchievementsL10n.of(context);
    return BlocBuilder<AchievementPreviewBloc, Achievement>(
      builder: (context, achievement) => Scaffold(
        appBar: McAppBar(
          title: achievement.name,
          titleKey: achievementPreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: achievementPreviewArtKey,
                    image: achievement.badge,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.profileAchievementsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<AchievementPreviewBloc>().add(
                      const AchievementPreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
