// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_favourites/src/domain/model/favourite.dart';
import 'package:library_favourites/src/presentation/bloc/library_favourites_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One favourite in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class FavouriteTile extends StatelessWidget {
  const FavouriteTile({required this.favourite, super.key});

  final Favourite favourite;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: favourite.title,
    image: favourite.cover,
    onTap: () => context.read<LibraryFavouritesBloc>().add(
      LibraryFavouritesEvent.preview(favourite),
    ),
  );
}
