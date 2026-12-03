// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:news_feed/src/domain/api/news_feed_api.dart';
import 'package:news_feed/src/domain/model/article.dart';
import 'package:news_feed/src/domain/model/article_mapper.dart';
import 'package:news_feed/src/domain/model/articles_query.dart';

/// Pages of articles as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class NewsFeedRepository {
  const NewsFeedRepository(this._api);

  final NewsFeedApi _api;

  Future<Result<Page<Article>, ApiFailure>> fetchPage(ArticlesQuery q) =>
      apiCall(
        () async => (await _api.getArticles(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
