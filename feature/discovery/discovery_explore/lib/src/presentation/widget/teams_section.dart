import 'package:discovery_explore/src/domain/model/discovery_explore.dart';
import 'package:discovery_explore/src/domain/model/discovery_explore_analytics.dart';
import 'package:discovery_explore/src/presentation/bloc/teams_bloc.dart';
import 'package:discovery_explore/src/presentation/widget/discovery_explore_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// The teams section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class TeamsSection extends StatelessWidget {
  const TeamsSection({super.key});

  static const _section = DiscoveryExploreSection.teams;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.discoveryExploreL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return DiscoveryExploreSectionFrame(
      section: _section,
      title: l10n.discoveryExploreTeams,
      child: BlocBuilder<TeamsBloc, TeamsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.discoveryExploreSectionLoading(
              l10n.discoveryExploreTeams,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.discoveryExploreTeamsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.discoveryExploreTeamsError,
            error: error,
            onRetry: () =>
                context.read<TeamsBloc>().add(const TeamsEvent.retry()),
          ),
          ready: (teams) => SectionCarousel(
            section: _section,
            height: height,
            itemWidth: _cardWidth,
            count: teams.length,
            itemBuilder: (context, i) => _TeamCard(team: teams[i]),
          ),
        ),
      ),
    );
  }
}

class _TeamCard extends StatelessWidget {
  const _TeamCard({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) => McMediaCard(
    key: ValueKey('discovery_explore.teams.${team.id.value}'),
    title: team.name,
    image: team.emblem,
    onTap: () => context.read<TeamsBloc>().add(TeamsEvent.open(team)),
  );
}
