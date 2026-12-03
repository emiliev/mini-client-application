// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';

import '../util/news_feed_env.dart';

/// Usage: the articles list shows {40} articles
///
/// The grid's item count: every loaded article, on screen or not.
Future<void> theArticlesListShowsArticles(
  WidgetTester tester,
  int count,
) async => expect(articlesShown(tester), count);
