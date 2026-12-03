// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/l10n/library_history_l10n.dart';
import 'package:library_history/src/presentation/bloc/library_history_bloc.dart';
import 'package:library_history/src/presentation/widget/failure_message.dart';
import 'package:library_history/src/presentation/widget/visit_tile.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the visits grid, for tests.
const visitsGridKey = ValueKey<String>('library_history.grid');

/// The list page: provides its bloc and nothing else (Tide).
class LibraryHistoryPage extends StatelessWidget {
  const LibraryHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<LibraryHistoryBloc>(),
      child: const _LibraryHistoryPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _LibraryHistoryPageContent extends StatelessWidget {
  const _LibraryHistoryPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryHistoryL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<LibraryHistoryBloc>();
    void retry() => bloc.add(const LibraryHistoryEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.libraryHistoryTitle,
      ),
      body: BlocBuilder<LibraryHistoryBloc, LibraryHistoryState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.libraryHistoryLoading),
          failure: (error, _) => McErrorView(
            title: l10n.libraryHistoryErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Visit>(
            key: visitsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, visit, _) => VisitTile(visit: visit),
            onLoadMore: () => bloc.add(const LibraryHistoryEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(LibraryHistoryEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.libraryHistoryEmptyTitle,
            emptyMessage: l10n.libraryHistoryEmptyMessage,
            errorTitle: l10n.libraryHistoryErrorTitle,
            footerErrorMessage: l10n.libraryHistoryLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.libraryHistoryLoading,
          ),
        ),
      ),
    );
  }
}
