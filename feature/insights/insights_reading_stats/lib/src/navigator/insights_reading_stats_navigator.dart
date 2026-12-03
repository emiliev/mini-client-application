// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:insights_reading_stats/src/domain/model/download_id.dart';
import 'package:insights_reading_stats/src/domain/model/visit_id.dart';
import 'package:insights_reading_stats/src/domain/model/volume_id.dart';

/// What insights_reading_stats needs from outside: intents in the feature's own
/// language, never routes (plan 01 §4.1). Only blocs call it.
abstract interface class InsightsReadingStatsNavigator {
  /// Leaves the feature: openVisit.
  void openVisit(VisitId id);

  /// Leaves the feature: openDownload.
  void openDownload(DownloadId id);

  /// Leaves the feature: openVolume.
  void openVolume(VolumeId id);
}
