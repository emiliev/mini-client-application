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
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/l10n/stories_arcs_l10n.dart';
import 'package:stories_arcs/src/presentation/bloc/stories_arcs_bloc.dart';
import 'package:stories_arcs/src/presentation/widget/arc_tile.dart';
import 'package:stories_arcs/src/presentation/widget/failure_message.dart';

/// Key of the arcs grid, for tests.
const arcsGridKey = ValueKey<String>('stories_arcs.grid');

/// The list page: provides its bloc and nothing else (Tide).
class StoriesArcsPage extends StatelessWidget {
  const StoriesArcsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<StoriesArcsBloc>(),
      child: const _StoriesArcsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _StoriesArcsPageContent extends StatelessWidget {
  const _StoriesArcsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoriesArcsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<StoriesArcsBloc>();
    void retry() => bloc.add(const StoriesArcsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.storiesArcsTitle,
      ),
      body: BlocBuilder<StoriesArcsBloc, StoriesArcsState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.storiesArcsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.storiesArcsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Arc>(
            key: arcsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, arc, _) => ArcTile(arc: arc),
            onLoadMore: () => bloc.add(const StoriesArcsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(StoriesArcsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.storiesArcsEmptyTitle,
            emptyMessage: l10n.storiesArcsEmptyMessage,
            errorTitle: l10n.storiesArcsErrorTitle,
            footerErrorMessage: l10n.storiesArcsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.storiesArcsLoading,
          ),
        ),
      ),
    );
  }
}
