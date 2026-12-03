// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:series_list/series_list.dart';

import '../util/series_list_env.dart';

/// Usage: the app was asked to open run {'Lanternfall Annals'}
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
