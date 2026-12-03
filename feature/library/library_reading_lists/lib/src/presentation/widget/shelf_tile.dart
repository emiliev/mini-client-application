// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';
import 'package:library_reading_lists/src/presentation/bloc/library_reading_lists_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One shelf in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class ShelfTile extends StatelessWidget {
  const ShelfTile({required this.shelf, super.key});

  final Shelf shelf;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: shelf.name,
    image: shelf.cover,
    onTap: () => context.read<LibraryReadingListsBloc>().add(
      LibraryReadingListsEvent.preview(shelf),
    ),
  );
}
