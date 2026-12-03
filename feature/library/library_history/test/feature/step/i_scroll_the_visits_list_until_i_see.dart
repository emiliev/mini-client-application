// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/library_history_env.dart';

/// Usage: I scroll the visits list until I see {'Foxglove page 3'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the visits list keeps its scroll position`.
Future<void> iScrollTheVisitsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: visitsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(visitsScrollPosition(tester).pixels);
}
