// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:library_collections/src/domain/model/volume.dart';
import 'package:library_collections/src/navigator/library_collections_navigator.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class VolumePreviewEvent {
  const VolumePreviewEvent();

  /// "Open details": hand over to the app.
  const factory VolumePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends VolumePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the volume the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class VolumePreviewBloc extends McBloc<VolumePreviewEvent, Volume> {
  VolumePreviewBloc(
    @factoryParam Volume volume,
    this._navigator,
    Monitoring monitoring,
  ) : super(volume, monitoring: monitoring) {
    on<VolumePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openVolume(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final LibraryCollectionsNavigator _navigator;
}
