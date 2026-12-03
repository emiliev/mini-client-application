// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:profile_achievements/profile_achievements.dart';

import '../util/profile_achievements_env.dart';

/// Usage: the app was asked to open achievement {'Bronze Collector'}
///
/// The navigator contract: `openAchievement` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenAchievement(
  WidgetTester tester,
  String name,
) async {
  final navigator = achievementsNavigator();
  final id = AchievementId(achievementNamed(name).id);
  verify(() => navigator.openAchievement(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
