import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_order_details/src/domain/model/purchase_id.dart';

part 'purchase.freezed.dart';

/// A purchase as this page shows it.
@freezed
abstract class Purchase with _$Purchase {
  const factory Purchase({
    required PurchaseId id,
    required String reference,
    required String status,
    required int items,
    required int total,
  }) = _Purchase;
}
