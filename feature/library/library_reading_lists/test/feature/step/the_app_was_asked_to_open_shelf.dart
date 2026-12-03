// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:library_reading_lists/library_reading_lists.dart';
import 'package:mocktail/mocktail.dart';

import '../util/library_reading_lists_env.dart';

/// Usage: the app was asked to open shelf {'Bedtime favourites'}
///
/// The navigator contract: `openShelf` with [name]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenShelf(
  WidgetTester tester,
  String name,
) async {
  final navigator = shelvesNavigator();
  final id = ShelfId(shelfNamed(name).id);
  verify(() => navigator.openShelf(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
