// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:series_list/src/domain/model/run_dto.dart';

part 'series_list_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class SeriesListApi {
  @factoryMethod
  factory SeriesListApi(Dio dio) = _SeriesListApi;

  @GET('v1/runs')
  Future<ApiPage<RunDto>> getRuns({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
