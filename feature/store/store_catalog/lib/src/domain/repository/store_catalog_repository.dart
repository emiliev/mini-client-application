// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:injectable/injectable.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_api_errors/mc_api_errors.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:mc_prelude/mc_prelude.dart';
import 'package:store_catalog/src/domain/api/store_catalog_api.dart';
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/domain/model/product_mapper.dart';
import 'package:store_catalog/src/domain/model/products_query.dart';

/// Pages of products as values, never exceptions. Stateless (Tide): what
/// the user selected lives in the flow state, not here.
@injectable
class StoreCatalogRepository {
  const StoreCatalogRepository(this._api);

  final StoreCatalogApi _api;

  Future<Result<Page<Product>, ApiFailure>> fetchPage(ProductsQuery q) =>
      apiCall(
        () async => (await _api.getProducts(
          offset: q.offset,
          limit: q.limit,
        )).toDomain(),
      );
}
