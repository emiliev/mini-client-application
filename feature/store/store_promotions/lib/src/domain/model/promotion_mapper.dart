// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';
import 'package:store_promotions/src/domain/model/promotion_dto.dart';
import 'package:store_promotions/src/domain/model/promotion_id.dart';

/// Wire to domain.
extension PromotionDtoMapper on PromotionDto {
  Promotion toDomain() =>
      Promotion(id: PromotionId(id), name: name, banner: banner.toDomain());
}

extension PromotionBannerDtoMapper on PromotionBannerDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension PromotionPageMapper on ApiPage<PromotionDto> {
  Page<Promotion> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
