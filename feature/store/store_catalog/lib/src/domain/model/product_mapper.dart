// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:store_catalog/src/domain/model/product.dart';
import 'package:store_catalog/src/domain/model/product_dto.dart';
import 'package:store_catalog/src/domain/model/product_id.dart';

/// Wire to domain.
extension ProductDtoMapper on ProductDto {
  Product toDomain() =>
      Product(id: ProductId(id), name: name, cover: cover.toDomain());
}

extension ProductCoverDtoMapper on ProductCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension ProductPageMapper on ApiPage<ProductDto> {
  Page<Product> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
