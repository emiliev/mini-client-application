// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'review.freezed.dart';

@freezed
abstract class Review with _$Review {
  const factory Review({
    required ReviewId id,
    required String headline,
    required ApiImage avatar,
  }) = _Review;
}
