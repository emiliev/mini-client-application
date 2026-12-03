// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:teams_list/src/domain/model/team.dart';
import 'package:teams_list/src/presentation/bloc/teams_list_bloc.dart';

/// One team in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class TeamTile extends StatelessWidget {
  const TeamTile({required this.team, super.key});

  final Team team;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: team.name,
    image: team.emblem,
    onTap: () => context.read<TeamsListBloc>().add(
      TeamsListEvent.preview(team),
    ),
  );
}
