// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:store_orders/src/domain/model/purchase_dto.dart';

part 'store_orders_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class StoreOrdersApi {
  @factoryMethod
  factory StoreOrdersApi(Dio dio) = _StoreOrdersApi;

  @GET('v1/purchases')
  Future<ApiPage<PurchaseDto>> getPurchases({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
