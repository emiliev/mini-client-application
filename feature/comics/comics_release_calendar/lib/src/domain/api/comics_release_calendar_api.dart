// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_release_calendar/src/domain/model/release_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'comics_release_calendar_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class ComicsReleaseCalendarApi {
  @factoryMethod
  factory ComicsReleaseCalendarApi(Dio dio) = _ComicsReleaseCalendarApi;

  @GET('v1/releases')
  Future<ApiPage<ReleaseDto>> getReleases({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
