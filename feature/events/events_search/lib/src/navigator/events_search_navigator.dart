// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_search/src/domain/model/event_id.dart';

/// What events_search needs from outside.
abstract interface class EventsSearchNavigator {
  /// Leaves the feature: openEvent.
  void openEvent(EventId id);
}
