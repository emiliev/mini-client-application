import 'package:comics_search/src/domain/model/issue_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'comics_search_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class ComicsSearchApi {
  @factoryMethod
  factory ComicsSearchApi(Dio dio) = _ComicsSearchApi;

  /// One page of the issues whose title starts with [prefix].
  @GET('v1/issues')
  Future<ApiPage<IssueDto>> getPage({
    @Query('titleStartsWith') required String prefix,
    @Query('orderBy') required String orderBy,
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
