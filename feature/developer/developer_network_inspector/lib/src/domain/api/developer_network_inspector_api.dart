// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/model/request_dto.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';

part 'developer_network_inspector_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class DeveloperNetworkInspectorApi {
  @factoryMethod
  factory DeveloperNetworkInspectorApi(Dio dio) = _DeveloperNetworkInspectorApi;

  @GET('v1/requests')
  Future<ApiPage<RequestDto>> getRequests({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
