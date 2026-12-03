// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_collections_env.dart';

/// Usage: I don't see the volume preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheVolumePreview(WidgetTester tester) async {
  expect(
    find.byKey(volumePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(volumesFlowState(tester).preview, isNull);
}
