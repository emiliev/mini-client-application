// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_buttons/mc_ds_buttons.dart';
import 'package:mc_ds_layout/mc_ds_layout.dart';
import 'package:mc_ds_media/mc_ds_media.dart';
import 'package:mc_ds_navigation/mc_ds_navigation.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:mc_media/mc_media.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/l10n/store_promotions_l10n.dart';
import 'package:store_promotions/src/presentation/bloc/promotion_preview_bloc.dart';

/// Key of the preview's title (the promotion's name), for tests.
const promotionPreviewTitleKey = ValueKey<String>(
  'store_promotions.preview.title',
);

/// Key of the preview's promotion art, for tests.
const promotionPreviewArtKey = ValueKey<String>('store_promotions.preview.art');

/// The in-flow preview of one promotion (a flow page, not a route): its art,
/// its name and its actions, each of which leaves the feature. The
/// flow keys it by the promotion's id, so another promotion gets a new page
/// and blocs.
class PromotionPreviewPage extends StatelessWidget {
  const PromotionPreviewPage({required this.promotion, super.key});

  /// The flow state's selection.
  final Promotion promotion;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          context.di<PromotionPreviewBloc>(parameter: promotion),
      child: const _PromotionPreviewContent(),
    );
  }
}

class _PromotionPreviewContent extends StatelessWidget {
  const _PromotionPreviewContent();

  @override
  Widget build(BuildContext context) {
    final l10n = StorePromotionsL10n.of(context);
    return BlocBuilder<PromotionPreviewBloc, Promotion>(
      builder: (context, promotion) => Scaffold(
        appBar: McAppBar(
          title: promotion.name,
          titleKey: promotionPreviewTitleKey,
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
                    key: promotionPreviewArtKey,
                    image: promotion.banner,
                    variant: ImageVariant.portraitLarge,
                  ),
                  const McGap.lg(),
                  McButton(
                    label: l10n.storePromotionsPreviewOpenDetails,
                    expand: true,
                    onPressed: () => context.read<PromotionPreviewBloc>().add(
                      const PromotionPreviewEvent.openDetails(),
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
