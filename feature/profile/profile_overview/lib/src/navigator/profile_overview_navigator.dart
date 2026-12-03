// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:profile_overview/src/domain/model/creator_id.dart';
import 'package:profile_overview/src/domain/model/location_id.dart';
import 'package:profile_overview/src/domain/model/team_id.dart';

/// What profile_overview needs from outside: intents in the feature's own
/// language, never routes (plan 01 §4.1). Only blocs call it.
abstract interface class ProfileOverviewNavigator {
  /// Leaves the feature: openTeam.
  void openTeam(TeamId id);

  /// Leaves the feature: openLocation.
  void openLocation(LocationId id);

  /// Leaves the feature: openCreator.
  void openCreator(CreatorId id);
}
