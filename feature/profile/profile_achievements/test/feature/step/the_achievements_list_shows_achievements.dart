// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/profile_achievements_env.dart';

/// Usage: the achievements list shows {48} achievements
///
/// The grid's item count: every loaded achievement, on screen or not.
Future<void> theAchievementsListShowsAchievements(
  WidgetTester tester,
  int count,
) async => expect(achievementsShown(tester), count);
