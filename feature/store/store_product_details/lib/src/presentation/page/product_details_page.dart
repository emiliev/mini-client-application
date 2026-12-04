import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_feedback/mc_ds_feedback.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_l10n_core/mc_l10n_core.dart';
import 'package:store_product_details/src/domain/model/product.dart';
import 'package:store_product_details/src/l10n/store_product_details_l10n.dart';
import 'package:store_product_details/src/presentation/bloc/product_details_bloc.dart';
import 'package:store_product_details/src/presentation/bloc/product_favourite_bloc.dart';
import 'package:store_product_details/src/presentation/widget/failure_message.dart';
import 'package:store_product_details/src/presentation/widget/favourite_toggle.dart';

/// Key of the details page's scrolling body, for tests.
const productDetailsBodyKey = ValueKey<String>('store_product_details.body');

/// The details page: provides its blocs and nothing else (Tide).
class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // The only DI lookups in UI code (R17).
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => context.di<ProductDetailsBloc>()),
        BlocProvider(create: (context) => context.di<ProductFavouriteBloc>()),
      ],
      child: const _ProductDetailsPageContent(),
    );
  }
}

/// Maps each bloc state to UI.
class _ProductDetailsPageContent extends StatelessWidget {
  const _ProductDetailsPageContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoreProductDetailsL10n.of(context);
    final core = McL10nCoreL10n.of(context);
    return BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
      builder: (context, state) => Scaffold(
        appBar: McAppBar(
          leading: const McFlowBackButton(),
          title: state.maybeWhen(
            success: (product) => product.name,
            orElse: () => l10n.storeProductDetailsTitle,
          ),
        ),
        body: state.when(
          loading: () =>
              McLoading(semanticLabel: l10n.storeProductDetailsLoading),
          notFound: () => McEmptyView(
            title: l10n.storeProductDetailsNotFoundTitle,
            message: l10n.storeProductDetailsNotFoundMessage,
          ),
          failure: (error, _) => McErrorView(
            title: l10n.storeProductDetailsErrorTitle,
            message: failureMessage(error, core),
            retryLabel: core.commonRetry,
            onRetry: () => context.read<ProductDetailsBloc>().add(
              const ProductDetailsEvent.load(),
            ),
          ),
          success: (product) => _Sections(product: product),
        ),
      ),
    );
  }
}

/// The loaded product, section by section.
class _Sections extends StatelessWidget {
  const _Sections({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListView(
      key: productDetailsBodyKey,
      padding: const EdgeInsets.all(16),
      children: [
        const FavouriteToggle(),
      ],
    );
  }
}
