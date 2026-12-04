// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:help_glossary/src/domain/model/term.dart';
import 'package:help_glossary/src/presentation/bloc/help_glossary_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One term in the grid: its term and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class TermTile extends StatelessWidget {
  const TermTile({required this.term, super.key});

  final Term term;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: term.term,
    image: term.picture,
    onTap: () => context.read<HelpGlossaryBloc>().add(
      HelpGlossaryEvent.preview(term),
    ),
  );
}
