// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/community_comments_env.dart';

/// Usage: I scroll the comments list until I see {'Missed that panel'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the comments list keeps its scroll position`.
Future<void> iScrollTheCommentsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: commentsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(commentsScrollPosition(tester).pixels);
}
