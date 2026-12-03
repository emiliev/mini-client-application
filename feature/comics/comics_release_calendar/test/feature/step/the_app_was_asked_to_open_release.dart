// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/comics_release_calendar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/comics_release_calendar_env.dart';

/// Usage: the app was asked to open release {'April week 1'}
///
/// The navigator contract: `openRelease` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenRelease(
  WidgetTester tester,
  String title,
) async {
  final navigator = releasesNavigator();
  final id = ReleaseId(releaseTitled(title).id);
  verify(() => navigator.openRelease(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
