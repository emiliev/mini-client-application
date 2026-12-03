// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/characters_appearances.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/characters_appearances_env.dart';

/// Usage: the app was asked to open appearance {'Ashfall #4'}
///
/// The navigator contract: `openAppearance` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenAppearance(
  WidgetTester tester,
  String title,
) async {
  final navigator = appearancesNavigator();
  final id = AppearanceId(appearanceTitled(title).id);
  verify(() => navigator.openAppearance(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
