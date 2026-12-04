// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:notifications_inbox/src/domain/model/alert_dto.dart';
import 'package:retrofit/retrofit.dart';

part 'notifications_inbox_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class NotificationsInboxApi {
  @factoryMethod
  factory NotificationsInboxApi(Dio dio) = _NotificationsInboxApi;

  @GET('v1/alerts')
  Future<ApiPage<AlertDto>> getAlerts({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
