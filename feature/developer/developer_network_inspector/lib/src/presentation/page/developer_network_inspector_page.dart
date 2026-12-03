// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'dart:async';

import 'package:developer_network_inspector/src/domain/model/request.dart';
import 'package:developer_network_inspector/src/l10n/developer_network_inspector_l10n.dart';
import 'package:developer_network_inspector/src/presentation/bloc/developer_network_inspector_bloc.dart';
import 'package:developer_network_inspector/src/presentation/widget/failure_message.dart';
import 'package:developer_network_inspector/src/presentation/widget/request_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_lists/mc_ds_lists.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';

/// Key of the requests grid, for tests.
const requestsGridKey = ValueKey<String>('developer_network_inspector.grid');

/// The list page: provides its bloc and nothing else (Tide).
class DeveloperNetworkInspectorPage extends StatelessWidget {
  const DeveloperNetworkInspectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<DeveloperNetworkInspectorBloc>(),
      child: const _DeveloperNetworkInspectorPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _DeveloperNetworkInspectorPageContent extends StatelessWidget {
  const _DeveloperNetworkInspectorPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = DeveloperNetworkInspectorL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<DeveloperNetworkInspectorBloc>();
    void retry() => bloc.add(const DeveloperNetworkInspectorEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.developerNetworkInspectorTitle,
      ),
      body:
          BlocBuilder<
            DeveloperNetworkInspectorBloc,
            DeveloperNetworkInspectorState
          >(
            builder: (context, state) => state.when(
              loading: () => McLoading(
                semanticLabel: l10n.developerNetworkInspectorLoading,
              ),
              failure: (error, _) => McErrorView(
                title: l10n.developerNetworkInspectorErrorTitle,
                message: failureMessage(error, core),
                retryLabel: core.commonRetry,
                onRetry: retry,
              ),
              success: (page) => McPagedGrid<Request>(
                key: requestsGridKey,
                state: page,
                cellHeight: (width, textScaler) => McMediaCard.heightFor(
                  width: width,
                  textScaler: textScaler,
                  hasSubtitle: false,
                ),
                itemBuilder: (context, request, _) =>
                    RequestTile(request: request),
                onLoadMore: () =>
                    bloc.add(const DeveloperNetworkInspectorEvent.loadMore()),
                onRetry: retry,
                onRefresh: () {
                  final done = Completer<void>();
                  bloc.add(DeveloperNetworkInspectorEvent.refresh(done));
                  return done.future;
                },
                emptyTitle: l10n.developerNetworkInspectorEmptyTitle,
                emptyMessage: l10n.developerNetworkInspectorEmptyMessage,
                errorTitle: l10n.developerNetworkInspectorErrorTitle,
                footerErrorMessage:
                    l10n.developerNetworkInspectorLoadMoreFailed,
                retryLabel: core.commonRetry,
                loadingLabel: l10n.developerNetworkInspectorLoading,
              ),
            ),
          ),
    );
  }
}
