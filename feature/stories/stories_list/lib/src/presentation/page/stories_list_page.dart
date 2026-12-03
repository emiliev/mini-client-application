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
import 'package:stories_list/src/domain/model/story.dart';
import 'package:stories_list/src/l10n/stories_list_l10n.dart';
import 'package:stories_list/src/presentation/bloc/stories_list_bloc.dart';
import 'package:stories_list/src/presentation/widget/failure_message.dart';
import 'package:stories_list/src/presentation/widget/story_tile.dart';

/// Key of the stories grid, for tests.
const storiesGridKey = ValueKey<String>('stories_list.grid');

/// The list page: provides its bloc and nothing else (Tide).
class StoriesListPage extends StatelessWidget {
  const StoriesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<StoriesListBloc>(),
      child: const _StoriesListPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _StoriesListPageContent extends StatelessWidget {
  const _StoriesListPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoriesListL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<StoriesListBloc>();
    void retry() => bloc.add(const StoriesListEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.storiesListTitle,
      ),
      body: BlocBuilder<StoriesListBloc, StoriesListState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.storiesListLoading),
          failure: (error, _) => McErrorView(
            title: l10n.storiesListErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Story>(
            key: storiesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, story, _) => StoryTile(story: story),
            onLoadMore: () => bloc.add(const StoriesListEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(StoriesListEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.storiesListEmptyTitle,
            emptyMessage: l10n.storiesListEmptyMessage,
            errorTitle: l10n.storiesListErrorTitle,
            footerErrorMessage: l10n.storiesListLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.storiesListLoading,
          ),
        ),
      ),
    );
  }
}
