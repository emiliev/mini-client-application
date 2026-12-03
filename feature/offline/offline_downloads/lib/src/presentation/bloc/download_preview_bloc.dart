// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';
import 'package:offline_downloads/src/domain/model/download.dart';
import 'package:offline_downloads/src/navigator/offline_downloads_navigator.dart';

/// What the preview page asks for.
sealed class DownloadPreviewEvent {
  const DownloadPreviewEvent();

  /// "Open details": hand over to the app.
  const factory DownloadPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends DownloadPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the download the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class DownloadPreviewBloc extends McBloc<DownloadPreviewEvent, Download> {
  DownloadPreviewBloc(
    @factoryParam Download download,
    this._navigator,
    Monitoring monitoring,
  ) : super(download, monitoring: monitoring) {
    on<DownloadPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openDownload(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final OfflineDownloadsNavigator _navigator;
}
