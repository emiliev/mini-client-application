// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/events_chronology_env.dart';

/// Usage: I scroll the events list until I see {'Cobalt Convergence'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the events list keeps its scroll position`.
Future<void> iScrollTheEventsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: eventsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(eventsScrollPosition(tester).pixels);
}
