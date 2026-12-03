// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/library_favourites_env.dart';

/// Usage: I don't see the favourite preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheFavouritePreview(WidgetTester tester) async {
  expect(
    find.byKey(favouritePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(favouritesFlowState(tester).preview, isNull);
}
