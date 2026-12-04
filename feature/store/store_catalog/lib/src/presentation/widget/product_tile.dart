// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/presentation/bloc/store_catalog_bloc.dart';

/// One product in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class ProductTile extends StatelessWidget {
  const ProductTile({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: product.name,
    image: product.cover,
    onTap: () => context.read<StoreCatalogBloc>().add(
      StoreCatalogEvent.preview(product),
    ),
  );
}
