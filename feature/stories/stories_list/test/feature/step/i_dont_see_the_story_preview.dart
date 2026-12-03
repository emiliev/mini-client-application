// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/stories_list_env.dart';

/// Usage: I don't see the story preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheStoryPreview(WidgetTester tester) async {
  expect(
    find.byKey(storyPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(storiesFlowState(tester).preview, isNull);
}
