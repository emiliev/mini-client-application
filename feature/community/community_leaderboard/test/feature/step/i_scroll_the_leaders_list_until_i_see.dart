// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/community_leaderboard_env.dart';

/// Usage: I scroll the leaders list until I see {'Midnight Owl'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the leaders list keeps its scroll position`.
Future<void> iScrollTheLeadersListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: leadersScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(leadersScrollPosition(tester).pixels);
}
