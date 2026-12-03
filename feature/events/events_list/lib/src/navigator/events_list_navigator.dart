// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_list/src/domain/model/event_id.dart';

/// What events_list needs from outside.
abstract interface class EventsListNavigator {
  /// Leaves the feature: open event.
  void openEvent(EventId id);
}
