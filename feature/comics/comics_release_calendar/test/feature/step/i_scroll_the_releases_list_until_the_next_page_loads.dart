// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/comics_release_calendar_env.dart';

/// Usage: I scroll the releases list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more releases than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheReleasesListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = releasesShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(releasesScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (releasesShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before releases after 100 drags');
}
