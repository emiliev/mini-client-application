// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:locations_list/src/domain/model/location_id.dart';

/// What locations_list needs from outside.
abstract interface class LocationsListNavigator {
  /// Leaves the feature: open location.
  void openLocation(LocationId id);
}
