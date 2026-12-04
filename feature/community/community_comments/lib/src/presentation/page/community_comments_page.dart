// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/l10n/community_comments_l10n.dart';
import 'package:community_comments/src/presentation/bloc/community_comments_bloc.dart';
import 'package:community_comments/src/presentation/widget/comment_tile.dart';
import 'package:community_comments/src/presentation/widget/failure_message.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the comments grid, for tests.
const commentsGridKey = ValueKey<String>('community_comments.grid');

/// The list page: provides its bloc and nothing else (Tide).
class CommunityCommentsPage extends StatelessWidget {
  const CommunityCommentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<CommunityCommentsBloc>(),
      child: const _CommunityCommentsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _CommunityCommentsPageContent extends StatelessWidget {
  const _CommunityCommentsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityCommentsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<CommunityCommentsBloc>();
    void retry() => bloc.add(const CommunityCommentsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.communityCommentsTitle,
      ),
      body: BlocBuilder<CommunityCommentsBloc, CommunityCommentsState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.communityCommentsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.communityCommentsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Comment>(
            key: commentsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, comment, _) => CommentTile(comment: comment),
            onLoadMore: () => bloc.add(const CommunityCommentsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(CommunityCommentsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.communityCommentsEmptyTitle,
            emptyMessage: l10n.communityCommentsEmptyMessage,
            errorTitle: l10n.communityCommentsErrorTitle,
            footerErrorMessage: l10n.communityCommentsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.communityCommentsLoading,
          ),
        ),
      ),
    );
  }
}
