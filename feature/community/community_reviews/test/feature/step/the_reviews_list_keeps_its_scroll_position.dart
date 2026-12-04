// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_reviews_env.dart';

/// Usage: the reviews list keeps its scroll position
///
/// The grid is where `I scroll the reviews list until I see` left it, and
/// that was not the top.
Future<void> theReviewsListKeepsItsScrollPosition(
  WidgetTester tester,
) async {
  final remembered = rememberedScrollOffset();
  expect(remembered, isNotNull, reason: 'no earlier step scrolled the list');
  expect(remembered, greaterThan(0), reason: 'the list was scrolled down');
  expect(reviewsScrollPosition(tester).pixels, remembered);
}
