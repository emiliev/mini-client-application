// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:offline_downloads/src/domain/model/download_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'offline_downloads_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class OfflineDownloadsApi {
  @factoryMethod
  factory OfflineDownloadsApi(Dio dio) = _OfflineDownloadsApi;

  @GET('v1/downloads')
  Future<ApiPage<DownloadDto>> getDownloads({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
