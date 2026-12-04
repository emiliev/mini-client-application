// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:store_promotions/src/domain/model/promotion_id.dart';

part 'promotion.freezed.dart';

@freezed
abstract class Promotion with _$Promotion {
  const factory Promotion({
    required PromotionId id,
    required String name,
    required ApiImage banner,
  }) = _Promotion;
}
