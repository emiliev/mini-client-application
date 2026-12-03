// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/domain/model/creator.dart';
import 'package:creators_list/src/presentation/bloc/creators_list_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One creator in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class CreatorTile extends StatelessWidget {
  const CreatorTile({required this.creator, super.key});

  final Creator creator;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: creator.name,
    image: creator.portrait,
    onTap: () => context.read<CreatorsListBloc>().add(
      CreatorsListEvent.preview(creator),
    ),
  );
}
