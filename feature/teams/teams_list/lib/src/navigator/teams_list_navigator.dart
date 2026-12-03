// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:teams_list/src/domain/model/team_id.dart';

/// What teams_list needs from outside.
abstract interface class TeamsListNavigator {
  /// Leaves the feature: open team.
  void openTeam(TeamId id);
}
