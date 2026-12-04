// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/l10n/community_leaderboard_l10n.dart';
import 'package:community_leaderboard/src/presentation/bloc/community_leaderboard_bloc.dart';
import 'package:community_leaderboard/src/presentation/widget/failure_message.dart';
import 'package:community_leaderboard/src/presentation/widget/leader_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the leaders grid, for tests.
const leadersGridKey = ValueKey<String>('community_leaderboard.grid');

/// The list page: provides its bloc and nothing else (Tide).
class CommunityLeaderboardPage extends StatelessWidget {
  const CommunityLeaderboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<CommunityLeaderboardBloc>(),
      child: const _CommunityLeaderboardPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _CommunityLeaderboardPageContent extends StatelessWidget {
  const _CommunityLeaderboardPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityLeaderboardL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<CommunityLeaderboardBloc>();
    void retry() => bloc.add(const CommunityLeaderboardEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.communityLeaderboardTitle,
      ),
      body: BlocBuilder<CommunityLeaderboardBloc, CommunityLeaderboardState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.communityLeaderboardLoading),
          failure: (error, _) => McErrorView(
            title: l10n.communityLeaderboardErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Leader>(
            key: leadersGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, leader, _) => LeaderTile(leader: leader),
            onLoadMore: () =>
                bloc.add(const CommunityLeaderboardEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(CommunityLeaderboardEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.communityLeaderboardEmptyTitle,
            emptyMessage: l10n.communityLeaderboardEmptyMessage,
            errorTitle: l10n.communityLeaderboardErrorTitle,
            footerErrorMessage: l10n.communityLeaderboardLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.communityLeaderboardLoading,
          ),
        ),
      ),
    );
  }
}
