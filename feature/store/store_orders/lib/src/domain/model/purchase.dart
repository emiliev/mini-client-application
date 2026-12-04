// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:store_orders/src/domain/model/purchase_id.dart';

part 'purchase.freezed.dart';

@freezed
abstract class Purchase with _$Purchase {
  const factory Purchase({
    required PurchaseId id,
    required String reference,
    required ApiImage cover,
  }) = _Purchase;
}
