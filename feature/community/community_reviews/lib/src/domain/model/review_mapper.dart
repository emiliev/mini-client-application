// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review.dart';
import 'package:community_reviews/src/domain/model/review_dto.dart';
import 'package:community_reviews/src/domain/model/review_id.dart';
import 'package:mc_api_client/mc_api_client.dart';
import 'package:mc_media/mc_media.dart';
import 'package:mc_paging/mc_paging.dart';

/// Wire to domain.
extension ReviewDtoMapper on ReviewDto {
  Review toDomain() =>
      Review(id: ReviewId(id), headline: headline, avatar: avatar.toDomain());
}

extension ReviewAvatarDtoMapper on ReviewAvatarDto {
  ApiImage toDomain() =>
      ApiImage(path: path, variant: ImageVariant.fromWire(variant));
}

/// The envelope as the paging kit's [Page].
extension ReviewPageMapper on ApiPage<ReviewDto> {
  Page<Review> toDomain() => Page(
    offset: offset,
    limit: limit,
    total: total,
    results: [for (final dto in results) dto.toDomain()],
  );
}
