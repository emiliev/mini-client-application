// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:comics_list/src/domain/model/issue.dart';
import 'package:comics_list/src/l10n/comics_list_l10n.dart';
import 'package:comics_list/src/presentation/bloc/comics_list_bloc.dart';
import 'package:comics_list/src/presentation/widget/failure_message.dart';
import 'package:comics_list/src/presentation/widget/issue_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the issues grid, for tests.
const issuesGridKey = ValueKey<String>('comics_list.grid');

/// The list page: provides its bloc and nothing else (Tide).
class ComicsListPage extends StatelessWidget {
  const ComicsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<ComicsListBloc>(),
      child: const _ComicsListPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _ComicsListPageContent extends StatelessWidget {
  const _ComicsListPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = ComicsListL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<ComicsListBloc>();
    void retry() => bloc.add(const ComicsListEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.comicsListTitle,
      ),
      body: BlocBuilder<ComicsListBloc, ComicsListState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.comicsListLoading),
          failure: (error, _) => McErrorView(
            title: l10n.comicsListErrorTitle,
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
            onLoadMore: () => bloc.add(const ComicsListEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(ComicsListEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.comicsListEmptyTitle,
            emptyMessage: l10n.comicsListEmptyMessage,
            errorTitle: l10n.comicsListErrorTitle,
            footerErrorMessage: l10n.comicsListLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.comicsListLoading,
          ),
        ),
      ),
    );
  }
}
