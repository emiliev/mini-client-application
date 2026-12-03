// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release_id.dart';

/// What comics_release_calendar needs from outside.
abstract interface class ComicsReleaseCalendarNavigator {
  /// Leaves the feature: open release.
  void openRelease(ReleaseId id);
}
