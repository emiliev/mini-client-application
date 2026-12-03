// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:series_search/series_search.dart';

import '../util/series_search_env.dart';

/// Usage: the app was asked to open run {'Lanternfall Annals'}
///
/// The navigator contract: `openRun` with [title]'s id (from the fixture
/// cast), exactly once, and nothing else.
Future<void> theAppWasAskedToOpenRun(
  WidgetTester tester,
  String title,
) async {
  final navigator = searchNavigator();
  verify(
    () => navigator.openRun(RunId(runTitled(title).id)),
  ).called(1);
  verifyNoMoreInteractions(navigator);
}
