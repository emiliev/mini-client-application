// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_search/creators_search.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/creators_search_env.dart';

/// Usage: the app was asked to open creator {'Ada Ashdown'}
///
/// The navigator contract: `openCreator` with [name]'s id (from the fixture
/// cast), exactly once, and nothing else.
Future<void> theAppWasAskedToOpenCreator(
  WidgetTester tester,
  String name,
) async {
  final navigator = searchNavigator();
  verify(
    () => navigator.openCreator(CreatorId(creatorNamed(name).id)),
  ).called(1);
  verifyNoMoreInteractions(navigator);
}
