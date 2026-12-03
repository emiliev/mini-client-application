// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:news_feed/news_feed.dart';

import '../util/news_feed_env.dart';

/// Usage: the app was asked to open article {'Behind the Brass Wardens'}
///
/// The navigator contract: `openArticle` with [headline]'s id, exactly once,
/// and nothing else.
Future<void> theAppWasAskedToOpenArticle(
  WidgetTester tester,
  String headline,
) async {
  final navigator = articlesNavigator();
  final id = ArticleId(articleHeadlined(headline).id);
  verify(() => navigator.openArticle(id)).called(1);
  verifyNoMoreInteractions(navigator);
}
