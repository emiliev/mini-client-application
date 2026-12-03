// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/stories_list_env.dart';

/// Usage: I scroll the stories list until I see {'Midnight Crossing'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the stories list keeps its scroll position`.
Future<void> iScrollTheStoriesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: storiesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(storiesScrollPosition(tester).pixels);
}
