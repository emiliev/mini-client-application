// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:discovery_recommendations/src/domain/model/run.dart';
import 'package:discovery_recommendations/src/l10n/discovery_recommendations_l10n.dart';
import 'package:discovery_recommendations/src/presentation/bloc/discovery_recommendations_bloc.dart';
import 'package:discovery_recommendations/src/presentation/widget/failure_message.dart';
import 'package:discovery_recommendations/src/presentation/widget/run_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the runs grid, for tests.
const runsGridKey = ValueKey<String>('discovery_recommendations.grid');

/// The list page: provides its bloc and nothing else (Tide).
class DiscoveryRecommendationsPage extends StatelessWidget {
  const DiscoveryRecommendationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<DiscoveryRecommendationsBloc>(),
      child: const _DiscoveryRecommendationsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _DiscoveryRecommendationsPageContent extends StatelessWidget {
  const _DiscoveryRecommendationsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = DiscoveryRecommendationsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<DiscoveryRecommendationsBloc>();
    void retry() => bloc.add(const DiscoveryRecommendationsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.discoveryRecommendationsTitle,
      ),
      body:
          BlocBuilder<
            DiscoveryRecommendationsBloc,
            DiscoveryRecommendationsState
          >(
            builder: (context, state) => state.when(
              loading: () => McLoading(
                semanticLabel: l10n.discoveryRecommendationsLoading,
              ),
              failure: (error, _) => McErrorView(
                title: l10n.discoveryRecommendationsErrorTitle,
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
                onLoadMore: () =>
                    bloc.add(const DiscoveryRecommendationsEvent.loadMore()),
                onRetry: retry,
                onRefresh: () {
                  final done = Completer<void>();
                  bloc.add(DiscoveryRecommendationsEvent.refresh(done));
                  return done.future;
                },
                emptyTitle: l10n.discoveryRecommendationsEmptyTitle,
                emptyMessage: l10n.discoveryRecommendationsEmptyMessage,
                errorTitle: l10n.discoveryRecommendationsErrorTitle,
                footerErrorMessage: l10n.discoveryRecommendationsLoadMoreFailed,
                retryLabel: core.commonRetry,
                loadingLabel: l10n.discoveryRecommendationsLoading,
              ),
            ),
          ),
    );
  }
}
