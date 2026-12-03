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
import 'package:series_issues/src/domain/model/issue.dart';
import 'package:series_issues/src/l10n/series_issues_l10n.dart';
import 'package:series_issues/src/presentation/bloc/series_issues_bloc.dart';
import 'package:series_issues/src/presentation/widget/failure_message.dart';
import 'package:series_issues/src/presentation/widget/issue_tile.dart';

/// Key of the issues grid, for tests.
const issuesGridKey = ValueKey<String>('series_issues.grid');

/// The list page: provides its bloc and nothing else (Tide).
class SeriesIssuesPage extends StatelessWidget {
  const SeriesIssuesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<SeriesIssuesBloc>(),
      child: const _SeriesIssuesPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _SeriesIssuesPageContent extends StatelessWidget {
  const _SeriesIssuesPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = SeriesIssuesL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<SeriesIssuesBloc>();
    void retry() => bloc.add(const SeriesIssuesEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.seriesIssuesTitle,
      ),
      body: BlocBuilder<SeriesIssuesBloc, SeriesIssuesState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.seriesIssuesLoading),
          failure: (error, _) => McErrorView(
            title: l10n.seriesIssuesErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Issue>(
            key: issuesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, issue, _) => IssueTile(issue: issue),
            onLoadMore: () => bloc.add(const SeriesIssuesEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(SeriesIssuesEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.seriesIssuesEmptyTitle,
            emptyMessage: l10n.seriesIssuesEmptyMessage,
            errorTitle: l10n.seriesIssuesErrorTitle,
            footerErrorMessage: l10n.seriesIssuesLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.seriesIssuesLoading,
          ),
        ),
      ),
    );
  }
}
