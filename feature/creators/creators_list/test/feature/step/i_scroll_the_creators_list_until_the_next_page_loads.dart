// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/creators_list_env.dart';

/// Usage: I scroll the creators list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more creators than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheCreatorsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = creatorsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(creatorsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (creatorsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before creators after 100 drags');
}
