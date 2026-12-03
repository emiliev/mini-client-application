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
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/l10n/profile_achievements_l10n.dart';
import 'package:profile_achievements/src/presentation/bloc/profile_achievements_bloc.dart';
import 'package:profile_achievements/src/presentation/widget/achievement_tile.dart';
import 'package:profile_achievements/src/presentation/widget/failure_message.dart';

/// Key of the achievements grid, for tests.
const achievementsGridKey = ValueKey<String>('profile_achievements.grid');

/// The list page: provides its bloc and nothing else (Tide).
class ProfileAchievementsPage extends StatelessWidget {
  const ProfileAchievementsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<ProfileAchievementsBloc>(),
      child: const _ProfileAchievementsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _ProfileAchievementsPageContent extends StatelessWidget {
  const _ProfileAchievementsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ProfileAchievementsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<ProfileAchievementsBloc>();
    void retry() => bloc.add(const ProfileAchievementsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.profileAchievementsTitle,
      ),
      body: BlocBuilder<ProfileAchievementsBloc, ProfileAchievementsState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.profileAchievementsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.profileAchievementsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Achievement>(
            key: achievementsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, achievement, _) =>
                AchievementTile(achievement: achievement),
            onLoadMore: () =>
                bloc.add(const ProfileAchievementsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(ProfileAchievementsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.profileAchievementsEmptyTitle,
            emptyMessage: l10n.profileAchievementsEmptyMessage,
            errorTitle: l10n.profileAchievementsErrorTitle,
            footerErrorMessage: l10n.profileAchievementsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.profileAchievementsLoading,
          ),
        ),
      ),
    );
  }
}
