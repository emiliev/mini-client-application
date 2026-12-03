import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stories_search/src/domain/model/story_dto.dart';

part 'stories_search_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class StoriesSearchApi {
  @factoryMethod
  factory StoriesSearchApi(Dio dio) = _StoriesSearchApi;

  /// One page of the stories whose title starts with [prefix].
  @GET('v1/stories')
  Future<ApiPage<StoryDto>> getPage({
    @Query('titleStartsWith') required String prefix,
    @Query('orderBy') required String orderBy,
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
