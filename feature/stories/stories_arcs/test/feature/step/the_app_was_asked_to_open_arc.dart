// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stories_arcs/stories_arcs.dart';

import '../util/stories_arcs_env.dart';

/// Usage: the app was asked to open arc {'Ashen Chapter'}
///
/// The navigator contract: `openArc` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenArc(
  WidgetTester tester,
  String name,
) async {
  final navigator = arcsNavigator();
  final id = ArcId(arcNamed(name).id);
  verify(() => navigator.openArc(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
