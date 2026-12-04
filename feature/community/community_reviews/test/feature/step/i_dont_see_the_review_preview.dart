// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_reviews_env.dart';

/// Usage: I don't see the review preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheReviewPreview(WidgetTester tester) async {
  expect(
    find.byKey(reviewPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(reviewsFlowState(tester).preview, isNull);
}
