// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/comics_release_calendar_env.dart';

/// Usage: I scroll the releases list until I see {'June week 2'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the releases list keeps its scroll position`.
Future<void> iScrollTheReleasesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: releasesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(releasesScrollPosition(tester).pixels);
}
