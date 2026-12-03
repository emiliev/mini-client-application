// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/profile_achievements_env.dart';

/// Usage: I scroll the achievements list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more achievements than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheAchievementsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = achievementsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(achievementsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (achievementsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before achievements after 100 drags');
}
