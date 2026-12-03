// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mc_ds_cards/mc_ds_cards.dart';
import 'package:profile_achievements/src/domain/model/achievement.dart';
import 'package:profile_achievements/src/presentation/bloc/profile_achievements_bloc.dart';

/// One achievement in the grid: its name and bundled art on a media card.
/// A tap dispatches an event; only the bloc changes the flow (plan 01 §4.1).
class AchievementTile extends StatelessWidget {
  const AchievementTile({required this.achievement, super.key});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) => McMediaCard(
    title: achievement.name,
    image: achievement.badge,
    onTap: () => context.read<ProfileAchievementsBloc>().add(
      ProfileAchievementsEvent.preview(achievement),
    ),
  );
}
