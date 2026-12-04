// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/discovery_recommendations_env.dart';

/// Usage: I scroll the runs list until I see {'Lanternmoor Tales'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the runs list keeps its scroll position`.
Future<void> iScrollTheRunsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: runsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(runsScrollPosition(tester).pixels);
}
