// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/stories_arcs_env.dart';

/// Usage: I scroll the arcs list until I see {'Endless Run'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the arcs list keeps its scroll position`.
Future<void> iScrollTheArcsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: arcsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(arcsScrollPosition(tester).pixels);
}
