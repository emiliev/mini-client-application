// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:news_feed/src/domain/model/article_id.dart';

/// What news_feed needs from outside.
abstract interface class NewsFeedNavigator {
  /// Leaves the feature: open article.
  void openArticle(ArticleId id);
}
