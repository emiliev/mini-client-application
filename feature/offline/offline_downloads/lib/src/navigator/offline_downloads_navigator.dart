// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:offline_downloads/src/domain/model/download_id.dart';

/// What offline_downloads needs from outside.
abstract interface class OfflineDownloadsNavigator {
  /// Leaves the feature: open download.
  void openDownload(DownloadId id);
}
