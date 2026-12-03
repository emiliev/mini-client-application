import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:series_search/src/domain/model/run_dto.dart';

part 'series_search_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class SeriesSearchApi {
  @factoryMethod
  factory SeriesSearchApi(Dio dio) = _SeriesSearchApi;

  /// One page of the runs whose title starts with [prefix].
  @GET('v1/runs')
  Future<ApiPage<RunDto>> getPage({
    @Query('titleStartsWith') required String prefix,
    @Query('orderBy') required String orderBy,
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
