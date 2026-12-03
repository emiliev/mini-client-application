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
import 'package:series_list/src/domain/model/run.dart';
import 'package:series_list/src/l10n/series_list_l10n.dart';
import 'package:series_list/src/presentation/bloc/series_list_bloc.dart';
import 'package:series_list/src/presentation/widget/failure_message.dart';
import 'package:series_list/src/presentation/widget/run_tile.dart';

/// Key of the runs grid, for tests.
const runsGridKey = ValueKey<String>('series_list.grid');

/// The list page: provides its bloc and nothing else (Tide).
class SeriesListPage extends StatelessWidget {
  const SeriesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<SeriesListBloc>(),
      child: const _SeriesListPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _SeriesListPageContent extends StatelessWidget {
  const _SeriesListPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesListL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<SeriesListBloc>();
    void retry() => bloc.add(const SeriesListEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.seriesListTitle,
      ),
      body: BlocBuilder<SeriesListBloc, SeriesListState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.seriesListLoading),
          failure: (error, _) => McErrorView(
            title: l10n.seriesListErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Run>(
            key: runsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, run, _) => RunTile(run: run),
            onLoadMore: () => bloc.add(const SeriesListEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(SeriesListEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.seriesListEmptyTitle,
            emptyMessage: l10n.seriesListEmptyMessage,
            errorTitle: l10n.seriesListErrorTitle,
            footerErrorMessage: l10n.seriesListLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.seriesListLoading,
          ),
        ),
      ),
    );
  }
}
