import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:stories_search/src/domain/api/stories_search_api.dart';
import 'package:stories_search/src/domain/model/story.dart';
import 'package:stories_search/src/domain/model/story_facets.dart';
import 'package:stories_search/src/domain/model/story_mapper.dart';

/// Pages of matching stories as values, never exceptions. Stateless
/// (Tide): which query and facets are on screen live in the bloc.
@injectable
class StoriesSearchRepository {
  const StoriesSearchRepository(this._api);

  final StoriesSearchApi _api;

  Future<Result<Page<Story>, ApiFailure>> fetchPage(
    StoriesSearchQuery query,
  ) => apiCall(
    () async => (await _api.getPage(
      prefix: query.prefix,
      orderBy: query.facets.sort.wireName,
      offset: query.offset,
      limit: query.limit,
    )).toDomain(),
  );
}
