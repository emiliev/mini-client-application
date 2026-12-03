// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stories_list/src/domain/model/story_dto.dart';

part 'stories_list_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class StoriesListApi {
  @factoryMethod
  factory StoriesListApi(Dio dio) = _StoriesListApi;

  @GET('v1/stories')
  Future<ApiPage<StoryDto>> getStories({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
