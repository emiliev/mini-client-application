// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/creators_bibliography_env.dart';

/// Usage: I don't see the issue preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheIssuePreview(WidgetTester tester) async {
  expect(
    find.byKey(issuePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(issuesFlowState(tester).preview, isNull);
}
