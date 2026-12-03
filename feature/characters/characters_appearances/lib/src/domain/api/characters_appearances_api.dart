// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'characters_appearances_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class CharactersAppearancesApi {
  @factoryMethod
  factory CharactersAppearancesApi(Dio dio) = _CharactersAppearancesApi;

  @GET('v1/appearances')
  Future<ApiPage<AppearanceDto>> getAppearances({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 20,
  });
}
