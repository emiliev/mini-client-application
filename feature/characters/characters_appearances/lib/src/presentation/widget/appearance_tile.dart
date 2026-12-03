// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:characters_appearances/src/presentation/bloc/characters_appearances_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One appearance in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class AppearanceTile extends StatelessWidget {
  const AppearanceTile({required this.appearance, super.key});

  final Appearance appearance;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: appearance.title,
    image: appearance.cover,
    onTap: () => context.read<CharactersAppearancesBloc>().add(
      CharactersAppearancesEvent.preview(appearance),
    ),
  );
}
