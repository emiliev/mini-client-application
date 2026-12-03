// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/developer_network_inspector_env.dart';

/// Usage: I scroll the requests list until I see {'OPTIONS /v1/comics'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the requests list keeps its scroll position`.
Future<void> iScrollTheRequestsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: requestsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(requestsScrollPosition(tester).pixels);
}
