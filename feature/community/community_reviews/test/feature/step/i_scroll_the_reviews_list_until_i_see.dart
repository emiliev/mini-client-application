// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/community_reviews_env.dart';

/// Usage: I scroll the reviews list until I see {'A quiet run'}
///
/// Drags the grid until [name] is on screen, then remembers the scroll
/// position for `the reviews list keeps its scroll position`.
Future<void> iScrollTheReviewsListUntilISee(
  WidgetTester tester,
  String name,
) async {
  await tester.scrollUntilVisible(
    find.text(name),
    200,
    scrollable: reviewsScrollable(),
  );
  await mcSettle(tester);
  rememberScrollOffset(reviewsScrollPosition(tester).pixels);
}
