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
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/l10n/store_catalog_l10n.dart';
import 'package:store_catalog/src/presentation/bloc/store_catalog_bloc.dart';
import 'package:store_catalog/src/presentation/widget/failure_message.dart';
import 'package:store_catalog/src/presentation/widget/product_tile.dart';

/// Key of the products grid, for tests.
const productsGridKey = ValueKey<String>('store_catalog.grid');

/// The list page: provides its bloc and nothing else (Tide).
class StoreCatalogPage extends StatelessWidget {
  const StoreCatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<StoreCatalogBloc>(),
      child: const _StoreCatalogPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _StoreCatalogPageContent extends StatelessWidget {
  const _StoreCatalogPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoreCatalogL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<StoreCatalogBloc>();
    void retry() => bloc.add(const StoreCatalogEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.storeCatalogTitle,
      ),
      body: BlocBuilder<StoreCatalogBloc, StoreCatalogState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.storeCatalogLoading),
          failure: (error, _) => McErrorView(
            title: l10n.storeCatalogErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Product>(
            key: productsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, product, _) => ProductTile(product: product),
            onLoadMore: () => bloc.add(const StoreCatalogEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(StoreCatalogEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.storeCatalogEmptyTitle,
            emptyMessage: l10n.storeCatalogEmptyMessage,
            errorTitle: l10n.storeCatalogErrorTitle,
            footerErrorMessage: l10n.storeCatalogLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.storeCatalogLoading,
          ),
        ),
      ),
    );
  }
}
