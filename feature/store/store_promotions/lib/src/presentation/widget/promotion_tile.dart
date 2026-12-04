// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/presentation/bloc/store_promotions_bloc.dart';

/// One promotion in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class PromotionTile extends StatelessWidget {
  const PromotionTile({required this.promotion, super.key});

  final Promotion promotion;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: promotion.name,
    image: promotion.banner,
    onTap: () => context.read<StorePromotionsBloc>().add(
      StorePromotionsEvent.preview(promotion),
    ),
  );
}
