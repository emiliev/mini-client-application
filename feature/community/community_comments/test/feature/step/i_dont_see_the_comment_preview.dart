// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/community_comments_env.dart';

/// Usage: I don't see the comment preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheCommentPreview(WidgetTester tester) async {
  expect(
    find.byKey(commentPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(commentsFlowState(tester).preview, isNull);
}
