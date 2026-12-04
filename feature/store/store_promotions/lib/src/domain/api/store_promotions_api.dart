// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:retrofit/retrofit.dart';
import 'package:store_promotions/src/domain/model/promotion_dto.dart';

part 'store_promotions_api.g.dart';

/// The feature's own retrofit API on the shared `Dio` (Tide: one per
/// feature). The `Dio` comes from the root container (a `RootImport`).
///
/// Paths are relative (no leading `/`): `AppConfig.apiBaseUrl` ends with `/`.
@injectable
@RestApi()
abstract class StorePromotionsApi {
  @factoryMethod
  factory StorePromotionsApi(Dio dio) = _StorePromotionsApi;

  @GET('v1/promotions')
  Future<ApiPage<PromotionDto>> getPromotions({
    @Query('offset') int offset = 0,
    @Query('limit') int limit = 24,
  });
}
