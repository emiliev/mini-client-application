// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:flutter/widgets.dart';
import 'package:mc_feature_flow/mc_feature_flow.dart';
import 'package:news_feed/src/di/di_initializer.dart';
import 'package:news_feed/src/di/flow_scope.dart';
import 'package:news_feed/src/flow/news_feed_flow_state.dart';
import 'package:news_feed/src/l10n/news_feed_l10n.dart';
import 'package:news_feed/src/navigator/news_feed_navigator.dart';
import 'package:news_feed/src/presentation/page/article_preview_page.dart';
import 'package:news_feed/src/presentation/page/news_feed_page.dart';

/// The feature's only entry point (R4): a paged grid of articles whose
/// preview opens inside the flow, and whose actions leave the feature
/// through [navigator].
///
/// The app builds it from a route with the navigator implementation from
/// its wiring; tests pass a mock.
class NewsFeedFlow extends StatelessWidget {
  const NewsFeedFlow({required this.navigator, super.key});

  final NewsFeedNavigator navigator;

  @override
  Widget build(BuildContext context) => FeatureFlow<NewsFeedFlowState>(
    flowInitializer: const NewsFeedDIInitializer(),
    rootImports: newsFeedRootImports,
    provide: (scope) => scope.registerSingleton<NewsFeedNavigator>(navigator),
    localizationsDelegates: const [NewsFeedL10n.delegate],
    state: const NewsFeedFlowState(),
    onGeneratePages: (state) => [
      const McFlowPage(name: 'list', child: NewsFeedPage()),
      if (state.preview case final article?)
        McFlowPage(
          name: 'preview',
          arguments: article.id,
          child: ArticlePreviewPage(
            key: ValueKey(article.id),
            article: article,
          ),
        ),
    ],
  );
}
