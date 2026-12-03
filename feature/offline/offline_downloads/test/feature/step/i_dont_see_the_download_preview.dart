// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/offline_downloads_env.dart';

/// Usage: I don't see the download preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheDownloadPreview(WidgetTester tester) async {
  expect(
    find.byKey(downloadPreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(downloadsFlowState(tester).preview, isNull);
}
