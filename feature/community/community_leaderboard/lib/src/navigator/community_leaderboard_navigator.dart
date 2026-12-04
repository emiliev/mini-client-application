// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_leaderboard/src/domain/model/leader_id.dart';

/// What community_leaderboard needs from outside.
abstract interface class CommunityLeaderboardNavigator {
  /// Leaves the feature: open leader.
  void openLeader(LeaderId id);
}
