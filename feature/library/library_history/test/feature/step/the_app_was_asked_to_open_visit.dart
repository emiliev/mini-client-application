// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:library_history/library_history.dart';
import 'package:mocktail/mocktail.dart';

import '../util/library_history_env.dart';

/// Usage: the app was asked to open visit {'Cloudgate page 2'}
///
/// The navigator contract: `openVisit` with [title]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenVisit(
  WidgetTester tester,
  String title,
) async {
  final navigator = visitsNavigator();
  final id = VisitId(visitTitled(title).id);
  verify(() => navigator.openVisit(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
