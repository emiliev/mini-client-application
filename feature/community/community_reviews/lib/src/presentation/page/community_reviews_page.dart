// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/l10n/community_reviews_l10n.dart';
import 'package:community_reviews/src/presentation/bloc/community_reviews_bloc.dart';
import 'package:community_reviews/src/presentation/widget/failure_message.dart';
import 'package:community_reviews/src/presentation/widget/review_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the reviews grid, for tests.
const reviewsGridKey = ValueKey<String>('community_reviews.grid');

/// The list page: provides its bloc and nothing else (Tide).
class CommunityReviewsPage extends StatelessWidget {
  const CommunityReviewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<CommunityReviewsBloc>(),
      child: const _CommunityReviewsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _CommunityReviewsPageContent extends StatelessWidget {
  const _CommunityReviewsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = CommunityReviewsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<CommunityReviewsBloc>();
    void retry() => bloc.add(const CommunityReviewsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.communityReviewsTitle,
      ),
      body: BlocBuilder<CommunityReviewsBloc, CommunityReviewsState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.communityReviewsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.communityReviewsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Review>(
            key: reviewsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, review, _) => ReviewTile(review: review),
            onLoadMore: () => bloc.add(const CommunityReviewsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(CommunityReviewsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.communityReviewsEmptyTitle,
            emptyMessage: l10n.communityReviewsEmptyMessage,
            errorTitle: l10n.communityReviewsErrorTitle,
            footerErrorMessage: l10n.communityReviewsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.communityReviewsLoading,
          ),
        ),
      ),
    );
  }
}
