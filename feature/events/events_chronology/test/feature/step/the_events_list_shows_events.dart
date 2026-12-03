// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/events_chronology_env.dart';

/// Usage: the events list shows {48} events
///
/// The grid's item count: every loaded event, on screen or not.
Future<void> theEventsListShowsEvents(
  WidgetTester tester,
  int count,
) async => expect(eventsShown(tester), count);
