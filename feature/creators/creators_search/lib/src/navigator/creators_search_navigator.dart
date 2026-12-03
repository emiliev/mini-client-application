// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_search/src/domain/model/creator_id.dart';

/// What creators_search needs from outside.
abstract interface class CreatorsSearchNavigator {
  /// Leaves the feature: openCreator.
  void openCreator(CreatorId id);
}
