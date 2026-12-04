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
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/l10n/store_promotions_l10n.dart';
import 'package:store_promotions/src/presentation/bloc/store_promotions_bloc.dart';
import 'package:store_promotions/src/presentation/widget/failure_message.dart';
import 'package:store_promotions/src/presentation/widget/promotion_tile.dart';

/// Key of the promotions grid, for tests.
const promotionsGridKey = ValueKey<String>('store_promotions.grid');

/// The list page: provides its bloc and nothing else (Tide).
class StorePromotionsPage extends StatelessWidget {
  const StorePromotionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookup in UI code (R17).
    return BlocProvider(
      create: (context) => context.di<StorePromotionsBloc>(),
      child: const _StorePromotionsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _StorePromotionsPageContent extends StatelessWidget {
  const _StorePromotionsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StorePromotionsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    final bloc = context.read<StorePromotionsBloc>();
    void retry() => bloc.add(const StorePromotionsEvent.retry());
    return Scaffold(
      appBar: McAppBar(
        // The flow has its own navigator: this leaves the flow from its root page.
        leading: const McFlowBackButton(),
        title: l10n.storePromotionsTitle,
      ),
      body: BlocBuilder<StorePromotionsBloc, StorePromotionsState>(
        builder: (context, state) => state.when(
          loading: () => McLoading(semanticLabel: l10n.storePromotionsLoading),
          failure: (error, _) => McErrorView(
            title: l10n.storePromotionsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: retry,
          ),
          success: (page) => McPagedGrid<Promotion>(
            key: promotionsGridKey,
            state: page,
            cellHeight: (width, textScaler) => McMediaCard.heightFor(
              width: width,
              textScaler: textScaler,
              hasSubtitle: false,
            ),
            itemBuilder: (context, promotion, _) =>
                PromotionTile(promotion: promotion),
            onLoadMore: () => bloc.add(const StorePromotionsEvent.loadMore()),
            onRetry: retry,
            onRefresh: () {
              final done = Completer<void>();
              bloc.add(StorePromotionsEvent.refresh(done));
              return done.future;
            },
            emptyTitle: l10n.storePromotionsEmptyTitle,
            emptyMessage: l10n.storePromotionsEmptyMessage,
            errorTitle: l10n.storePromotionsErrorTitle,
            footerErrorMessage: l10n.storePromotionsLoadMoreFailed,
            retryLabel: core.commonRetry,
            loadingLabel: l10n.storePromotionsLoading,
          ),
        ),
      ),
    );
  }
}
