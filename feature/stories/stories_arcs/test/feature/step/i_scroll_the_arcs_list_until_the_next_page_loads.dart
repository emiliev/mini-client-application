// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/stories_arcs_env.dart';

/// Usage: I scroll the arcs list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more arcs than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheArcsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = arcsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(arcsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (arcsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before arcs after 100 drags');
}
