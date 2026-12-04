// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/discovery_recommendations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/discovery_recommendations_env.dart';

/// Usage: the app was asked to open run {'Lanternfall Chronicles'}
///
/// The navigator contract: `openRun` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenRun(
  WidgetTester tester,
  String title,
) async {
  final navigator = runsNavigator();
  final id = RunId(runTitled(title).id);
  verify(() => navigator.openRun(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
