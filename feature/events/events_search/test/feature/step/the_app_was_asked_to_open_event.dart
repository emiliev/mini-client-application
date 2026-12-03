// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_search/events_search.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/events_search_env.dart';

/// Usage: the app was asked to open event {'Ashen Convergence'}
///
/// The navigator contract: `openEvent` with [name]'s id (from the fixture
/// cast), exactly once, and nothing else.
Future<void> theAppWasAskedToOpenEvent(
  WidgetTester tester,
  String name,
) async {
  final navigator = searchNavigator();
  verify(
    () => navigator.openEvent(EventId(eventNamed(name).id)),
  ).called(1);
  verifyNoMoreInteractions(navigator);
}
