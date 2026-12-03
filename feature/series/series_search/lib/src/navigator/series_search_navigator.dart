// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:series_search/src/domain/model/run_id.dart';

/// What series_search needs from outside.
abstract interface class SeriesSearchNavigator {
  /// Leaves the feature: openRun.
  void openRun(RunId id);
}
