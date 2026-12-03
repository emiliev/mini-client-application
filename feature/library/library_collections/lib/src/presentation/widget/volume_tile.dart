// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_collections/src/domain/model/volume.dart';
import 'package:library_collections/src/presentation/bloc/library_collections_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One volume in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class VolumeTile extends StatelessWidget {
  const VolumeTile({required this.volume, super.key});

  final Volume volume;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: volume.title,
    image: volume.cover,
    onTap: () => context.read<LibraryCollectionsBloc>().add(
      LibraryCollectionsEvent.preview(volume),
    ),
  );
}
