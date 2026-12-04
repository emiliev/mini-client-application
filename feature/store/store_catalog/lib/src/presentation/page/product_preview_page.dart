// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/l10n/store_catalog_l10n.dart';
import 'package:store_catalog/src/presentation/bloc/product_preview_bloc.dart';

/// Key of the preview's title (the product's name), for tests.
const productPreviewTitleKey = ValueKey<String>(
  'store_catalog.preview.title',
);

/// Key of the preview's product art, for tests.
const productPreviewArtKey = ValueKey<String>('store_catalog.preview.art');

/// The in-flow preview of one product (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the product's id, so another product gets a new page
/// and blocs.
class ProductPreviewPage extends StatelessWidget {
  const ProductPreviewPage({required this.product, super.key});

  /// The flow state's selection.
  final Product product;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<ProductPreviewBloc>(parameter: product),
      child: const _ProductPreviewContent(),
    );
  }
}

class _ProductPreviewContent extends StatelessWidget {
  const _ProductPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoreCatalogL10n.of(context);
    return BlocBuilder<ProductPreviewBloc, Product>(
      builder: (context, product) => Scaffold(
        appBar: McAppBar(
          title: product.name,
          titleKey: productPreviewTitleKey,
        ),
        body: ListView(
          padding: McInsets.vertical,
          children: [
            Padding(
              padding: McInsets.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  McImage(
                    key: productPreviewArtKey,
                    image: product.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.storeCatalogPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<ProductPreviewBloc>().add(
                      const ProductPreviewEvent.openDetails(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
