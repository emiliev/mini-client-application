// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_list/creators_list.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/creators_list_env.dart';

/// Usage: the app was asked to open creator {'Ada Ashdown'}
///
/// The navigator contract: `openCreator` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenCreator(
  WidgetTester tester,
  String name,
) async {
  final navigator = creatorsNavigator();
  final id = CreatorId(creatorNamed(name).id);
  verify(() => navigator.openCreator(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
