// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:stories_arcs/src/domain/model/arc_id.dart';

/// What stories_arcs needs from outside.
abstract interface class StoriesArcsNavigator {
  /// Leaves the feature: open arc.
  void openArc(ArcId id);
}
