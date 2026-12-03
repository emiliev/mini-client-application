// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/src/domain/model/creator_id.dart';

/// What creators_list needs from outside.
abstract interface class CreatorsListNavigator {
  /// Leaves the feature: open creator.
  void openCreator(CreatorId id);
}
