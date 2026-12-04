// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:discovery_trending/src/domain/model/issue_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'discovery_trending_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class DiscoveryTrendingApi {
  @factoryMethod
  factory DiscoveryTrendingApi(Dio dio) = _DiscoveryTrendingApi;

  @GET('v1/issues')
  Future<ApiPage<IssueDto>> getIssues({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
