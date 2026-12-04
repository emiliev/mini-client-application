// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'community_comments_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class CommunityCommentsApi {
  @factoryMethod
  factory CommunityCommentsApi(Dio dio) = _CommunityCommentsApi;

  @GET('v1/comments')
  Future<ApiPage<CommentDto>> getComments({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
