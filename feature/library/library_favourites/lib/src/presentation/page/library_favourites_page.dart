// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/l10n/library_favourites_l10n.dart';
import 'package:library_favourites/src/presentation/bloc/library_favourites_bloc.dart';
import 'package:library_favourites/src/presentation/widget/failure_message.dart';
import 'package:library_favourites/src/presentation/widget/favourite_tile.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the favourites grid, for tests.
const favouritesGridKey = ValueKey<String>('library_favourites.grid');

/// The list page: provides its bloc and nothing else (Tide).
class LibraryFavouritesPage extends StatelessWidget {
  const LibraryFavouritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<LibraryFavouritesBloc>(),
      child: const _LibraryFavouritesPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _LibraryFavouritesPageContent extends StatelessWidget {
  const _LibraryFavouritesPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryFavouritesL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<LibraryFavouritesBloc>();
    void retry() => bloc.add(const LibraryFavouritesEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.libraryFavouritesTitle,
      ),
      body: BlocBuilder<LibraryFavouritesBloc, LibraryFavouritesState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.libraryFavouritesLoading),
          failure: (error, _) => McErrorView(
            title: l10n.libraryFavouritesErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Favourite>(
            key: favouritesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, favourite, _) =>
                FavouriteTile(favourite: favourite),
            onLoadMore: () => bloc.add(const LibraryFavouritesEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(LibraryFavouritesEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.libraryFavouritesEmptyTitle,
            emptyMessage: l10n.libraryFavouritesEmptyMessage,
            errorTitle: l10n.libraryFavouritesErrorTitle,
            footerErrorMessage: l10n.libraryFavouritesLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.libraryFavouritesLoading,
          ),
        ),
      ),
    );
  }
}
