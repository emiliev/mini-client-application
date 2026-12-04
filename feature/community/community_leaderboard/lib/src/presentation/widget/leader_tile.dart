// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/model/leader.dart';
import 'package:community_leaderboard/src/presentation/bloc/community_leaderboard_bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';

/// One leader in the grid: its handle and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class LeaderTile extends StatelessWidget {
  const LeaderTile({required this.leader, super.key});

  final Leader leader;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: leader.handle,
    image: leader.avatar,
    onTap: () => context.read<CommunityLeaderboardBloc>().add(
      CommunityLeaderboardEvent.preview(leader),
    ),
  );
}
