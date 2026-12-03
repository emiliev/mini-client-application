// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/profile_achievements_env.dart';

/// Usage: I scroll the achievements list until I see {'Iron Archivist'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the achievements list keeps its scroll position`.
Future<void> iScrollTheAchievementsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: achievementsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(achievementsScrollPosition(tester).pixels);
}
