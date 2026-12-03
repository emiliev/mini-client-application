// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/news_feed_env.dart';

/// Usage: I don't see the article preview
///
/// The preview page left the flow, and the flow state selects nothing.
Future<void> iDontSeeTheArticlePreview(WidgetTester tester) async {
  expect(
    find.byKey(articlePreviewTitleKey, skipOffstage: false),
    findsNothing,
  );
  expect(articlesFlowState(tester).preview, isNull);
}
