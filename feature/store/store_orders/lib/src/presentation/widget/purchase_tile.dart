// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/presentation/bloc/store_orders_bloc.dart';

/// One purchase in the grid: its reference and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class PurchaseTile extends StatelessWidget {
  const PurchaseTile({required this.purchase, super.key});

  final Purchase purchase;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: purchase.reference,
    image: purchase.cover,
    onTap: () => context.read<StoreOrdersBloc>().add(
      StoreOrdersEvent.preview(purchase),
    ),
  );
}
