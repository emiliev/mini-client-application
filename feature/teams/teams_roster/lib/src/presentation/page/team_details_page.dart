import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:teams_roster/src/domain/model/team.dart';
import 'package:teams_roster/src/l10n/teams_roster_l10n.dart';
import 'package:teams_roster/src/presentation/bloc/team_details_bloc.dart';
import 'package:teams_roster/src/presentation/bloc/team_favourite_bloc.dart';
import 'package:teams_roster/src/presentation/widget/failure_message.dart';
import 'package:teams_roster/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const teamDetailsBodyKey = ValueKey<String>('teams_roster.body');

/// The details page: provides its blocs and nothing else (Tide).
class TeamDetailsPage extends StatelessWidget {
  const TeamDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<TeamDetailsBloc>()),
        BlocProvider(create: (context) => context.di<TeamFavouriteBloc>()),
      ],
      child: const _TeamDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _TeamDetailsPageContent extends StatelessWidget {
  const _TeamDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = TeamsRosterL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<TeamDetailsBloc, TeamDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (team) => team.name,
            orElse: () => l10n.teamsRosterTitle,
          ),
        ),
        body: state.when(
          loading: () => McLoading(semanticLabel: l10n.teamsRosterLoading),
          notFound: () => McEmptyView(
            title: l10n.teamsRosterNotFoundTitle,
            message: l10n.teamsRosterNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.teamsRosterErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<TeamDetailsBloc>().add(
              const TeamDetailsEvent.load(),
            ),
          ),
          success: (team) => _Sections(team: team),
        ),
      ),
    );
  }
}

/// The loaded team, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.team});

  final Team team;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: teamDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
