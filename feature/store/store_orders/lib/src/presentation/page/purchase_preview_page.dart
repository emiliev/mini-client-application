// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/l10n/store_orders_l10n.dart';
import 'package:store_orders/src/presentation/bloc/purchase_preview_bloc.dart';

/// Key of the preview's title (the purchase's reference), for tests.
const purchasePreviewTitleKey = ValueKey<String>(
  'store_orders.preview.title',
);

/// Key of the preview's purchase art, for tests.
const purchasePreviewArtKey = ValueKey<String>('store_orders.preview.art');

/// The in-flow preview of one purchase (a flow page, not a route): its art,
/// its reference and its actions, each of which leaves the feature. The
/// flow keys it by the purchase's id, so another purchase gets a new page
/// and blocs.
class PurchasePreviewPage extends StatelessWidget {
  const PurchasePreviewPage({required this.purchase, super.key});

  /// The flow state's selection.
  final Purchase purchase;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.di<PurchasePreviewBloc>(parameter: purchase),
      child: const _PurchasePreviewContent(),
    );
  }
}

class _PurchasePreviewContent extends StatelessWidget {
  const _PurchasePreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StoreOrdersL10n.of(context);
    return BlocBuilder<PurchasePreviewBloc, Purchase>(
      builder: (context, purchase) => Scaffold(
        appBar: McAppBar(
          title: purchase.reference,
          titleKey: purchasePreviewTitleKey,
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
                    key: purchasePreviewArtKey,
                    image: purchase.cover,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.storeOrdersPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<PurchasePreviewBloc>().add(
                      const PurchasePreviewEvent.openDetails(),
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
