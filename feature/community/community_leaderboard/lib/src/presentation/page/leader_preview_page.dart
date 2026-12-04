// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/l10n/community_leaderboard_l10n.dart';
import 'package:community_leaderboard/src/presentation/bloc/leader_preview_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';

/// Key of the preview's title (the leader's handle), for tests.
const leaderPreviewTitleKey = ValueKey<String>(
  'community_leaderboard.preview.title',
);

/// Key of the preview's leader art, for tests.
const leaderPreviewArtKey = ValueKey<String>(
  'community_leaderboard.preview.art',
);

/// The in-flow preview of one leader (a flow page, not a route): its art,
/// its handle and its actions, each of which leaves the feature. The
/// flow keys it by the leader's id, so another leader gets a new page
/// and blocs.
class LeaderPreviewPage extends StatelessWidget {
  const LeaderPreviewPage({required this.leader, super.key});

  /// The flow state's selection.
  final Leader leader;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<LeaderPreviewBloc>(parameter: leader),
      child: const _LeaderPreviewContent(),
    );
  }
}

class _LeaderPreviewContent extends StatelessWidget {
  const _LeaderPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityLeaderboardL10n.of(context);
    return BlocBuilder<LeaderPreviewBloc, Leader>(
      builder: (context, leader) => Scaffold(
        appBar: McAppBar(
          title: leader.handle,
          titleKey: leaderPreviewTitleKey,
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
                    key: leaderPreviewArtKey,
                    image: leader.avatar,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.communityLeaderboardPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<LeaderPreviewBloc>().add(
                      const LeaderPreviewEvent.openDetails(),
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
