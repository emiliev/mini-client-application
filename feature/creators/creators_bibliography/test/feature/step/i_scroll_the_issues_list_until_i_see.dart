// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/creators_bibliography_env.dart';

/// Usage: I scroll the issues list until I see {'Ashvale #9'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the issues list keeps its scroll position`.
Future<void> iScrollTheIssuesListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: issuesScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(issuesScrollPosition(tester).pixels);
}
