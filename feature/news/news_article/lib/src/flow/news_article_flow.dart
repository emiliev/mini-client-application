// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:news_article/src/di/di_initializer.dart';
import 'package:news_article/src/di/flow_scope.dart';
import 'package:news_article/src/domain/model/article_id.dart';
import 'package:news_article/src/flow/news_article_flow_state.dart';
import 'package:news_article/src/l10n/news_article_l10n.dart';
import 'package:news_article/src/navigator/news_article_navigator.dart';
import 'package:news_article/src/presentation/page/article_details_page.dart';

/// The feature's only entry point (R4): one article's page in sections,
/// whose actions leave the feature through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock. It starts from the id alone (plan 01 §4.4).
///
/// Immutable after creation: the flow reads [navigator] and [articleId] once,
/// when its scope opens (`provide:` runs once per flow instance). A rebuild
/// with a different navigator keeps the first one; a different [articleId]
/// builds a new flow (its `FeatureFlow` is keyed by it), with a fresh scope,
/// state and first page.
class NewsArticleFlow extends StatelessWidget {
  const NewsArticleFlow({
    required this.navigator,
    required this.articleId,
    super.key,
  });

  final NewsArticleNavigator navigator;

  /// The article to show.
  final ArticleId articleId;

  @override
  Widget build(BuildContext context) => FeatureFlow<NewsArticleFlowState>(
    key: ValueKey(articleId),
    flowInitializer: const NewsArticleDIInitializer(),
    rootImports: newsArticleRootImports,
    provide: (scope) =>
        scope.registerSingleton<NewsArticleNavigator>(navigator),
    localizationsDelegates: const [NewsArticleL10n.delegate],
    state: NewsArticleFlowState(articleId: articleId),
    onGeneratePages: (state) => [
      McFlowPage(
        name: 'details',
        arguments: state.articleId,
        child: const ArticleDetailsPage(),
      ),
    ],
  );
}
