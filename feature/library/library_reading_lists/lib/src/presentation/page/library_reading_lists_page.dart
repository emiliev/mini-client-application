// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/l10n/library_reading_lists_l10n.dart';
import 'package:library_reading_lists/src/presentation/bloc/library_reading_lists_bloc.dart';
import 'package:library_reading_lists/src/presentation/widget/failure_message.dart';
import 'package:library_reading_lists/src/presentation/widget/shelf_tile.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the shelves grid, for tests.
const shelvesGridKey = ValueKey<String>('library_reading_lists.grid');

/// The list page: provides its bloc and nothing else (Tide).
class LibraryReadingListsPage extends StatelessWidget {
  const LibraryReadingListsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<LibraryReadingListsBloc>(),
      child: const _LibraryReadingListsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _LibraryReadingListsPageContent extends StatelessWidget {
  const _LibraryReadingListsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryReadingListsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<LibraryReadingListsBloc>();
    void retry() => bloc.add(const LibraryReadingListsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.libraryReadingListsTitle,
      ),
      body: BlocBuilder<LibraryReadingListsBloc, LibraryReadingListsState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.libraryReadingListsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.libraryReadingListsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Shelf>(
            key: shelvesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, shelf, _) => ShelfTile(shelf: shelf),
            onLoadMore: () =>
                bloc.add(const LibraryReadingListsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(LibraryReadingListsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.libraryReadingListsEmptyTitle,
            emptyMessage: l10n.libraryReadingListsEmptyMessage,
            errorTitle: l10n.libraryReadingListsErrorTitle,
            footerErrorMessage: l10n.libraryReadingListsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.libraryReadingListsLoading,
          ),
        ),
      ),
    );
  }
}
