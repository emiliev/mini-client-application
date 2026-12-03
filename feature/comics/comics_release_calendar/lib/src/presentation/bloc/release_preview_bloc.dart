// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release.dart';
import 'package:comics_release_calendar/src/navigator/comics_release_calendar_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class ReleasePreviewEvent {
  const ReleasePreviewEvent();

  /// "Open details": hand over to the app.
  const factory ReleasePreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends ReleasePreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the release the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class ReleasePreviewBloc extends McBloc<ReleasePreviewEvent, Release> {
  ReleasePreviewBloc(
    @factoryParam Release release,
    this._navigator,
    Monitoring monitoring,
  ) : super(release, monitoring: monitoring) {
    on<ReleasePreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openRelease(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final ComicsReleaseCalendarNavigator _navigator;
}
