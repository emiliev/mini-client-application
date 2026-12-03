// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/events_chronology.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/events_chronology_env.dart';

/// Usage: the app was asked to open event {'Ashen Harvest'}
///
/// The navigator contract: `openEvent` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenEvent(
  WidgetTester tester,
  String name,
) async {
  final navigator = eventsNavigator();
  final id = EventId(eventNamed(name).id);
  verify(() => navigator.openEvent(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
