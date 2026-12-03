import 'package:creators_search/src/domain/model/creator_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'creators_search_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class CreatorsSearchApi {
  @factoryMethod
  factory CreatorsSearchApi(Dio dio) = _CreatorsSearchApi;

  /// One page of the creators whose name starts with [prefix].
  @GET('v1/creators')
  Future<ApiPage<CreatorDto>> getPage({
    @Query('nameStartsWith') required String prefix,
    @Query('orderBy') required String orderBy,
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
