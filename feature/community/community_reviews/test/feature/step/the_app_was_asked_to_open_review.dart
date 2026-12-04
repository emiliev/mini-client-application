// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/community_reviews.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../util/community_reviews_env.dart';

/// Usage: the app was asked to open review {'A bold debut'}
///
/// The navigator contract: `openReview` with [headline]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenReview(
  WidgetTester tester,
  String headline,
) async {
  final navigator = reviewsNavigator();
  final id = ReviewId(reviewHeadlined(headline).id);
  verify(() => navigator.openReview(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
