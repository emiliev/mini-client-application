// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/library_reading_lists_env.dart';

/// Usage: I scroll the shelves list until I see {'Sunday reads'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the shelves list keeps its scroll position`.
Future<void> iScrollTheShelvesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: shelvesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(shelvesScrollPosition(tester).pixels);
}
