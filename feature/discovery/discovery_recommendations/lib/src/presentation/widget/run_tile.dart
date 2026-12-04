// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/domain/model/run.dart';
import 'package:discovery_recommendations/src/presentation/bloc/discovery_recommendations_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One run in the grid: its title and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class RunTile extends StatelessWidget {
  const RunTile({required this.run, super.key});

  final Run run;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: run.title,
    image: run.cover,
    onTap: () => context.read<DiscoveryRecommendationsBloc>().add(
      DiscoveryRecommendationsEvent.preview(run),
    ),
  );
}
