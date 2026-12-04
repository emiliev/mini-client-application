// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:store_orders/src/domain/model/purchase.dart';
import 'package:store_orders/src/domain/model/purchase_dto.dart';
import 'package:store_orders/src/domain/model/purchase_id.dart';

/// Wire to domain.
extension PurchaseDtoMapper on PurchaseDto {
  Purchase toDomain() => Purchase(
    id: PurchaseId(id),
    reference: reference,
    cover: cover.toDomain(),
  );
}

extension PurchaseCoverDtoMapper on PurchaseCoverDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension PurchasePageMapper on ApiPage<PurchaseDto> {
  Page<Purchase> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
