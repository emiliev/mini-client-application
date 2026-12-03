// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/model/event_id.dart';

/// What events_chronology needs from outside.
abstract interface class EventsChronologyNavigator {
  /// Leaves the feature: open event.
  void openEvent(EventId id);
}
