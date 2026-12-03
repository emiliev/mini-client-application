// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:stories_arcs/src/domain/model/arc_dto.dart';

part 'stories_arcs_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class StoriesArcsApi {
  @factoryMethod
  factory StoriesArcsApi(Dio dio) = _StoriesArcsApi;

  @GET('v1/arcs')
  Future<ApiPage<ArcDto>> getArcs({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
