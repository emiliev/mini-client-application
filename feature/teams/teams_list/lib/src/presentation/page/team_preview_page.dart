// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:teams_list/src/domain/model/team.dart';
import 'package:teams_list/src/l10n/teams_list_l10n.dart';
import 'package:teams_list/src/presentation/bloc/team_preview_bloc.dart';

/// Key of the preview's title (the team's name), for tests.
const teamPreviewTitleKey = ValueKey<String>(
  'teams_list.preview.title',
);

/// Key of the preview's team art, for tests.
const teamPreviewArtKey = ValueKey<String>('teams_list.preview.art');

/// The in-flow preview of one team (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the team's id, so another team gets a new page
/// and blocs.
class TeamPreviewPage extends StatelessWidget {
  const TeamPreviewPage({required this.team, super.key});

  /// The flow state's selection.
  final Team team;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<TeamPreviewBloc>(parameter: team),
      child: const _TeamPreviewContent(),
    );
  }
}

class _TeamPreviewContent extends StatelessWidget {
  const _TeamPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = TeamsListL10n.of(context);
    return BlocBuilder<TeamPreviewBloc, Team>(
      builder: (context, team) => Scaffold(
        appBar: McAppBar(
          title: team.name,
          titleKey: teamPreviewTitleKey,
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
                    key: teamPreviewArtKey,
                    image: team.emblem,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.teamsListPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<TeamPreviewBloc>().add(
                      const TeamPreviewEvent.openDetails(),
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
