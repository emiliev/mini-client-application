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
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/l10n/offline_downloads_l10n.dart';
import 'package:offline_downloads/src/presentation/bloc/offline_downloads_bloc.dart';
import 'package:offline_downloads/src/presentation/widget/download_tile.dart';
import 'package:offline_downloads/src/presentation/widget/failure_message.dart';

/// Key of the downloads grid, for tests.
const downloadsGridKey = ValueKey<String>('offline_downloads.grid');

/// The list page: provides its bloc and nothing else (Tide).
class OfflineDownloadsPage extends StatelessWidget {
  const OfflineDownloadsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<OfflineDownloadsBloc>(),
      child: const _OfflineDownloadsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _OfflineDownloadsPageContent extends StatelessWidget {
  const _OfflineDownloadsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = OfflineDownloadsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<OfflineDownloadsBloc>();
    void retry() => bloc.add(const OfflineDownloadsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.offlineDownloadsTitle,
      ),
      body: BlocBuilder<OfflineDownloadsBloc, OfflineDownloadsState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.offlineDownloadsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.offlineDownloadsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Download>(
            key: downloadsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, download, _) =>
                DownloadTile(download: download),
            onLoadMore: () => bloc.add(const OfflineDownloadsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(OfflineDownloadsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.offlineDownloadsEmptyTitle,
            emptyMessage: l10n.offlineDownloadsEmptyMessage,
            errorTitle: l10n.offlineDownloadsErrorTitle,
            footerErrorMessage: l10n.offlineDownloadsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.offlineDownloadsLoading,
          ),
        ),
      ),
    );
  }
}
