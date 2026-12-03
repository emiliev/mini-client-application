// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:locations_list/src/domain/model/location.dart';
import 'package:locations_list/src/navigator/locations_list_navigator.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class LocationPreviewEvent {
  const LocationPreviewEvent();

  /// "Open details": hand over to the app.
  const factory LocationPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends LocationPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the location the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class LocationPreviewBloc extends McBloc<LocationPreviewEvent, Location> {
  LocationPreviewBloc(
    @factoryParam Location location,
    this._navigator,
    Monitoring monitoring,
  ) : super(location, monitoring: monitoring) {
    on<LocationPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openLocation(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final LocationsListNavigator _navigator;
}
