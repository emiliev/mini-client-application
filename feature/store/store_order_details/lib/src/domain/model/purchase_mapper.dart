import 'package:store_order_details/src/domain/model/purchase.dart';
import 'package:store_order_details/src/domain/model/purchase_dto.dart';
import 'package:store_order_details/src/domain/model/purchase_id.dart';

extension PurchaseDtoMapper on PurchaseDto {
  Purchase toDomain() => Purchase(
    id: PurchaseId(id),
    reference: reference,
    status: status,
    items: items,
    total: total,
  );
}
