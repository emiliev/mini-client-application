// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/developer_network_inspector_env.dart';

/// Usage: I scroll the requests list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more requests than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheRequestsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = requestsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(requestsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (requestsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before requests after 100 drags');
}
