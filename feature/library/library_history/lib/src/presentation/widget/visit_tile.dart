// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:library_history/src/domain/model/visit.dart';
import 'package:library_history/src/presentation/bloc/library_history_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One visit in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class VisitTile extends StatelessWidget {
  const VisitTile({required this.visit, super.key});

  final Visit visit;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: visit.title,
    image: visit.picture,
    onTap: () => context.read<LibraryHistoryBloc>().add(
      LibraryHistoryEvent.preview(visit),
    ),
  );
}
