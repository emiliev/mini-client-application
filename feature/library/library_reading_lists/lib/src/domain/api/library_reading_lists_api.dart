// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:library_reading_lists/src/domain/model/shelf_dto.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'library_reading_lists_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class LibraryReadingListsApi {
  @factoryMethod
  factory LibraryReadingListsApi(Dio dio) = _LibraryReadingListsApi;

  @GET('v1/shelves')
  Future<ApiPage<ShelfDto>> getShelves({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
