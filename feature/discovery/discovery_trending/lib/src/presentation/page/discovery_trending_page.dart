// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:discovery_trending/src/domain/model/issue.dart';
import 'package:discovery_trending/src/l10n/discovery_trending_l10n.dart';
import 'package:discovery_trending/src/presentation/bloc/discovery_trending_bloc.dart';
import 'package:discovery_trending/src/presentation/widget/failure_message.dart';
import 'package:discovery_trending/src/presentation/widget/issue_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the issues grid, for tests.
const issuesGridKey = ValueKey<String>('discovery_trending.grid');

/// The list page: provides its bloc and nothing else (Tide).
class DiscoveryTrendingPage extends StatelessWidget {
  const DiscoveryTrendingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<DiscoveryTrendingBloc>(),
      child: const _DiscoveryTrendingPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _DiscoveryTrendingPageContent extends StatelessWidget {
  const _DiscoveryTrendingPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = DiscoveryTrendingL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<DiscoveryTrendingBloc>();
    void retry() => bloc.add(const DiscoveryTrendingEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.discoveryTrendingTitle,
      ),
      body: BlocBuilder<DiscoveryTrendingBloc, DiscoveryTrendingState>(
        builder: (context, state) => state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.discoveryTrendingLoading),
          failure: (error, _) => McErrorView(
            title: l10n.discoveryTrendingErrorTitle,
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
            onLoadMore: () => bloc.add(const DiscoveryTrendingEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(DiscoveryTrendingEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.discoveryTrendingEmptyTitle,
            emptyMessage: l10n.discoveryTrendingEmptyMessage,
            errorTitle: l10n.discoveryTrendingErrorTitle,
            footerErrorMessage: l10n.discoveryTrendingLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.discoveryTrendingLoading,
          ),
        ),
      ),
    );
  }
}
