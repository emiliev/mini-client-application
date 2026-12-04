// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_reviews_env.dart';

/// Usage: the reviews list shows {40} reviews
///
/// The grid's item count: every loaded review, on screen or not.
Future<void> theReviewsListShowsReviews(
  WidgetTester tester,
  int count,
) async => expect(reviewsShown(tester), count);
