// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/notifications_inbox_env.dart';

/// Usage: I scroll the alerts list until I see {'Price drop on your list'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the alerts list keeps its scroll position`.
Future<void> iScrollTheAlertsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: alertsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(alertsScrollPosition(tester).pixels);
}
