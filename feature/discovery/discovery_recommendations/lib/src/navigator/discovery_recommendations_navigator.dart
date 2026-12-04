// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/domain/model/run_id.dart';

/// What discovery_recommendations needs from outside.
abstract interface class DiscoveryRecommendationsNavigator {
  /// Leaves the feature: open run.
  void openRun(RunId id);
}
