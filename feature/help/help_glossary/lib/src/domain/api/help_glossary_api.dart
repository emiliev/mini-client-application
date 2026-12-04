// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:help_glossary/src/domain/model/term_dto.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'help_glossary_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class HelpGlossaryApi {
  @factoryMethod
  factory HelpGlossaryApi(Dio dio) = _HelpGlossaryApi;

  @GET('v1/terms')
  Future<ApiPage<TermDto>> getTerms({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
