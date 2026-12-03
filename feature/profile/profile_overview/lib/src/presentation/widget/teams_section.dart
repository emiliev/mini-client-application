import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:profile_overview/src/domain/model/profile_overview.dart';
import 'package:profile_overview/src/domain/model/profile_overview_analytics.dart';
import 'package:profile_overview/src/presentation/bloc/teams_bloc.dart';
import 'package:profile_overview/src/presentation/widget/profile_overview_section.dart';

/// The teams section: a horizontal carousel of `McMediaCard`s, one per
/// record; a tap hands the record over to the app.
class TeamsSection extends StatelessWidget {
  const TeamsSection({super.key});

  static const _section = ProfileOverviewSection.teams;
  static const double _cardWidth = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.profileOverviewL10n;
    final height = McMediaCard.heightFor(
      width: _cardWidth,
      textScaler: MediaQuery.textScalerOf(context),
    );
    return ProfileOverviewSectionFrame(
      section: _section,
      title: l10n.profileOverviewTeams,
      child: BlocBuilder<TeamsBloc, TeamsState>(
        builder: (context, state) => state.when(
          loading: () => SectionSkeleton(
            section: _section,
            label: l10n.profileOverviewSectionLoading(
              l10n.profileOverviewTeams,
            ),
            height: height,
            itemWidth: _cardWidth,
          ),
          empty: () => SectionEmpty(
            section: _section,
            message: l10n.profileOverviewTeamsEmpty,
          ),
          failure: (error, _) => SectionError(
            section: _section,
            title: l10n.profileOverviewTeamsError,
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
    key: ValueKey('profile_overview.teams.${team.id.value}'),
    title: team.name,
    image: team.emblem,
    onTap: () => context.read<TeamsBloc>().add(TeamsEvent.open(team)),
  );
}
