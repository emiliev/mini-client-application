// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:stories_arcs/src/domain/model/arc.dart';
import 'package:stories_arcs/src/presentation/bloc/stories_arcs_bloc.dart';

/// One arc in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class ArcTile extends StatelessWidget {
  const ArcTile({required this.arc, super.key});

  final Arc arc;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: arc.name,
    image: arc.banner,
    onTap: () => context.read<StoriesArcsBloc>().add(
      StoriesArcsEvent.preview(arc),
    ),
  );
}
