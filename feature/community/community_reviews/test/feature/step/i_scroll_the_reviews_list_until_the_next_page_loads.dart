// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/community_reviews_env.dart';

/// Usage: I scroll the reviews list until the next page loads
///
/// Real drags, 200 px at a time, until the grid holds more reviews than
/// before (the load-more threshold fired and the page arrived).
Future<void> iScrollTheReviewsListUntilTheNextPageLoads(
  WidgetTester tester,
) async {
  final before = reviewsShown(tester);
  for (var drags = 0; drags < 100; drags++) {
    await tester.drag(reviewsScrollable(), const Offset(0, -200));
    await tester.pump(const Duration(milliseconds: 100));
    if (reviewsShown(tester) > before) {
      await mcSettle(tester);
      return;
    }
  }
  fail('the grid still holds $before reviews after 100 drags');
}
