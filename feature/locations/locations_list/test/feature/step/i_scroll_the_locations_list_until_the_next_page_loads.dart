// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/locations_list_env.dart';

/// Usage: I scroll the locations list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more locations than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheLocationsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = locationsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(locationsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (locationsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before locations after 100 drags');
}
