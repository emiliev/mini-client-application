// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/comics_release_calendar_env.dart';

/// Usage: I don't see the release preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheReleasePreview(WidgetTester tester) async {
  expect(
    find.byKey(releasePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(releasesFlowState(tester).preview, isNull);
}
