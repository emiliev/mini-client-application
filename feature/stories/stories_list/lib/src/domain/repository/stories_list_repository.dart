// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:stories_list/src/domain/api/stories_list_api.dart';
import 'package:stories_list/src/domain/model/stories_query.dart';
import 'package:stories_list/src/domain/model/story.dart';
import 'package:stories_list/src/domain/model/story_mapper.dart';

/// Pages of stories as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class StoriesListRepository {
  const StoriesListRepository(this._api);

  final StoriesListApi _api;

  Future<Result<Page<Story>, ApiFailure>> fetchPage(StoriesQuery q) => apiCall(
    () async => (await _api.getStories(
      offset: q.offset,
      limit: q.limit,
    )).toDomain(),
  );
}
