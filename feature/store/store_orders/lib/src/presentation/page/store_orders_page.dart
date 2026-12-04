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
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/l10n/store_orders_l10n.dart';
import 'package:store_orders/src/presentation/bloc/store_orders_bloc.dart';
import 'package:store_orders/src/presentation/widget/failure_message.dart';
import 'package:store_orders/src/presentation/widget/purchase_tile.dart';

/// Key of the purchases grid, for tests.
const purchasesGridKey = ValueKey<String>('store_orders.grid');

/// The list page: provides its bloc and nothing else (Tide).
class StoreOrdersPage extends StatelessWidget {
  const StoreOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<StoreOrdersBloc>(),
      child: const _StoreOrdersPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _StoreOrdersPageContent extends StatelessWidget {
  const _StoreOrdersPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoreOrdersL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<StoreOrdersBloc>();
    void retry() => bloc.add(const StoreOrdersEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.storeOrdersTitle,
      ),
      body: BlocBuilder<StoreOrdersBloc, StoreOrdersState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.storeOrdersLoading),
          failure: (error, _) => McErrorView(
            title: l10n.storeOrdersErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Purchase>(
            key: purchasesGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, purchase, _) =>
                PurchaseTile(purchase: purchase),
            onLoadMore: () => bloc.add(const StoreOrdersEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(StoreOrdersEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.storeOrdersEmptyTitle,
            emptyMessage: l10n.storeOrdersEmptyMessage,
            errorTitle: l10n.storeOrdersErrorTitle,
            footerErrorMessage: l10n.storeOrdersLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.storeOrdersLoading,
          ),
        ),
      ),
    );
  }
}
