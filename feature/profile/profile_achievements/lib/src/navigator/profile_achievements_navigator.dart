// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:profile_achievements/src/domain/model/achievement_id.dart';

/// What profile_achievements needs from outside.
abstract interface class ProfileAchievementsNavigator {
  /// Leaves the feature: open achievement.
  void openAchievement(AchievementId id);
}
