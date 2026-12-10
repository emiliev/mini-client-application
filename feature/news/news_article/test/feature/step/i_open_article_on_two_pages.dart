// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_utils/init_flow.dart';
import 'package:mc_test_utils/session.dart';
import 'package:news_article/news_article.dart';

import '../util/news_article_env.dart';

/// Usage: I open article {450054} on two pages
///
/// Two flows of the same article, one above the other (as two tabs or two
/// stacked routes would hold them), each with its own scope and blocs, over
/// one app root: one session, one bus, one backend.
Future<void> iOpenArticleOnTwoPages(WidgetTester tester, int id) async {
  await ensureArticlesContainer();
  Widget page(int n) => Expanded(
    child: KeyedSubtree(
      key: articlePageKey(n),
      child: NewsArticleFlow(
        navigator: articlesNavigator(),
        articleId: ArticleId(id),
      ),
    ),
  );
  await initFlow(
    tester,
    () => articlesTestHost(Column(children: [page(1), page(2)])),
  );
  await mcSettle(tester);
}
