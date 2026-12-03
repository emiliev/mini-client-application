// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/model/event.dart';
import 'package:events_chronology/src/navigator/events_chronology_navigator.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_bloc_kit/mc_bloc_kit.dart';
import 'package:mc_monitoring/mc_monitoring.dart';

/// What the preview page asks for.
sealed class EventPreviewEvent {
  const EventPreviewEvent();

  /// "Open details": hand over to the app.
  const factory EventPreviewEvent.openDetails() = _OpenDetails;
}

final class _OpenDetails extends EventPreviewEvent {
  const _OpenDetails();
}

/// The preview page's bloc. Its state is the event the flow state
/// selected (the summary the list loaded: no second request); its actions
/// leave the feature through the navigator, which only blocs call
/// (plan 01 §4.1).
@injectable
final class EventPreviewBloc extends McBloc<EventPreviewEvent, Event> {
  EventPreviewBloc(
    @factoryParam Event event,
    this._navigator,
    Monitoring monitoring,
  ) : super(event, monitoring: monitoring) {
    on<EventPreviewEvent>((event, emit) {
      switch (event) {
        case _OpenDetails():
          // mcgen:keep preview.openDetails
          _navigator.openEvent(state.id);
        // mcgen:end preview.openDetails
      }
    });
  }

  final EventsChronologyNavigator _navigator;
}
