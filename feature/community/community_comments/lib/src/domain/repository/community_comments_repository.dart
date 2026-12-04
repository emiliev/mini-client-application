// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/api/community_comments_api.dart';
import 'package:community_comments/src/domain/model/comment.dart';
import 'package:community_comments/src/domain/model/comment_mapper.dart';
import 'package:community_comments/src/domain/model/comments_query.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';

/// Pages of comments as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class CommunityCommentsRepository {
  const CommunityCommentsRepository(this._api);

  final CommunityCommentsApi _api;

  Future<Result<Page<Comment>, ApiFailure>> fetchPage(CommentsQuery q) =>
      apiCall(
        () async => (await _api.getComments(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
