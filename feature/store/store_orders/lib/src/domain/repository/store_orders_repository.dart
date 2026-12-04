// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:store_orders/src/domain/api/store_orders_api.dart';
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/domain/model/purchase_mapper.dart';
import 'package:store_orders/src/domain/model/purchases_query.dart';

/// Pages of purchases as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class StoreOrdersRepository {
  const StoreOrdersRepository(this._api);

  final StoreOrdersApi _api;

  Future<Result<Page<Purchase>, ApiFailure>> fetchPage(PurchasesQuery q) =>
      apiCall(
        () async => (await _api.getPurchases(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
