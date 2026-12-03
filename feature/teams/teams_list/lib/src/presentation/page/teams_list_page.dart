// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:teams_list/src/domain/model/team.dart';
import 'package:teams_list/src/l10n/teams_list_l10n.dart';
import 'package:teams_list/src/presentation/bloc/teams_list_bloc.dart';
import 'package:teams_list/src/presentation/widget/failure_message.dart';
import 'package:teams_list/src/presentation/widget/team_tile.dart';

/// Key of the teams grid, for tests.
const teamsGridKey = ValueKey<String>('teams_list.grid');

/// The list page: provides its bloc and nothing else (Tide).
class TeamsListPage extends StatelessWidget {
  const TeamsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<TeamsListBloc>(),
      child: const _TeamsListPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _TeamsListPageContent extends StatelessWidget {
  const _TeamsListPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = TeamsListL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<TeamsListBloc>();
    void retry() => bloc.add(const TeamsListEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.teamsListTitle,
      ),
      body: BlocBuilder<TeamsListBloc, TeamsListState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.teamsListLoading),
          failure: (error, _) => McErrorView(
            title: l10n.teamsListErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Team>(
            key: teamsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, team, _) => TeamTile(team: team),
            onLoadMore: () => bloc.add(const TeamsListEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(TeamsListEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.teamsListEmptyTitle,
            emptyMessage: l10n.teamsListEmptyMessage,
            errorTitle: l10n.teamsListErrorTitle,
            footerErrorMessage: l10n.teamsListLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.teamsListLoading,
          ),
        ),
      ),
    );
  }
}
