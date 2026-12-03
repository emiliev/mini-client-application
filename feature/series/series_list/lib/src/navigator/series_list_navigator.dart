// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:series_list/src/domain/model/run_id.dart';

/// What series_list needs from outside.
abstract interface class SeriesListNavigator {
  /// Leaves the feature: open run.
  void openRun(RunId id);
}
