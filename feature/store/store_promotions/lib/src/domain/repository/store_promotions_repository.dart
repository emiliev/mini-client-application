// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:store_promotions/src/domain/api/store_promotions_api.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/domain/model/promotion_mapper.dart';
import 'package:store_promotions/src/domain/model/promotions_query.dart';

/// Pages of promotions as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class StorePromotionsRepository {
  const StorePromotionsRepository(this._api);

  final StorePromotionsApi _api;

  Future<Result<Page<Promotion>, ApiFailure>> fetchPage(PromotionsQuery q) =>
      apiCall(
        () async => (await _api.getPromotions(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
