// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collections/src/domain/model/volume.dart';
import 'package:library_collections/src/l10n/library_collections_l10n.dart';
import 'package:library_collections/src/presentation/bloc/library_collections_bloc.dart';
import 'package:library_collections/src/presentation/widget/failure_message.dart';
import 'package:library_collections/src/presentation/widget/volume_tile.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the volumes grid, for tests.
const volumesGridKey = ValueKey<String>('library_collections.grid');

/// The list page: provides its bloc and nothing else (Tide).
class LibraryCollectionsPage extends StatelessWidget {
  const LibraryCollectionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<LibraryCollectionsBloc>(),
      child: const _LibraryCollectionsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _LibraryCollectionsPageContent extends StatelessWidget {
  const _LibraryCollectionsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = LibraryCollectionsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<LibraryCollectionsBloc>();
    void retry() => bloc.add(const LibraryCollectionsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.libraryCollectionsTitle,
      ),
      body: BlocBuilder<LibraryCollectionsBloc, LibraryCollectionsState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.libraryCollectionsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.libraryCollectionsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Volume>(
            key: volumesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, volume, _) => VolumeTile(volume: volume),
            onLoadMore: () =>
                bloc.add(const LibraryCollectionsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(LibraryCollectionsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.libraryCollectionsEmptyTitle,
            emptyMessage: l10n.libraryCollectionsEmptyMessage,
            errorTitle: l10n.libraryCollectionsErrorTitle,
            footerErrorMessage: l10n.libraryCollectionsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.libraryCollectionsLoading,
          ),
        ),
      ),
    );
  }
}
