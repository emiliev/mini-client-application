// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:profile_achievements/src/domain/model/achievement_id.dart';

part 'achievement.freezed.dart';

@freezed
abstract class Achievement with _$Achievement {
  const factory Achievement({
    required AchievementId id,
    required String name,
    required ApiImage badge,
  }) = _Achievement;
}
