// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:library_collections/src/domain/model/volume_dto.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'library_collections_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class LibraryCollectionsApi {
  @factoryMethod
  factory LibraryCollectionsApi(Dio dio) = _LibraryCollectionsApi;

  @GET('v1/volumes')
  Future<ApiPage<VolumeDto>> getVolumes({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
