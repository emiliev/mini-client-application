import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:store_order_details/src/domain/model/purchase.dart';
import 'package:store_order_details/src/l10n/store_order_details_l10n.dart';
import 'package:store_order_details/src/presentation/bloc/purchase_details_bloc.dart';
import 'package:store_order_details/src/presentation/bloc/purchase_favourite_bloc.dart';
import 'package:store_order_details/src/presentation/widget/failure_message.dart';
import 'package:store_order_details/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const purchaseDetailsBodyKey = ValueKey<String>('store_order_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class PurchaseDetailsPage extends StatelessWidget {
  const PurchaseDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<PurchaseDetailsBloc>()),
        BlocProvider(create: (context) => context.di<PurchaseFavouriteBloc>()),
      ],
      child: const _PurchaseDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _PurchaseDetailsPageContent extends StatelessWidget {
  const _PurchaseDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoreOrderDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<PurchaseDetailsBloc, PurchaseDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (purchase) => purchase.reference,
            orElse: () => l10n.storeOrderDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.storeOrderDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.storeOrderDetailsNotFoundTitle,
            message: l10n.storeOrderDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.storeOrderDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<PurchaseDetailsBloc>().add(
              const PurchaseDetailsEvent.load(),
            ),
          ),
          success: (purchase) => _Sections(purchase: purchase),
        ),
      ),
    );
  }
}

/// The loaded purchase, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.purchase});

  final Purchase purchase;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: purchaseDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
