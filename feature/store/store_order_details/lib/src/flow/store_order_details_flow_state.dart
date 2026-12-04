// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_order_details/src/domain/model/purchase_id.dart';

part 'store_order_details_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// purchase it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class StoreOrderDetailsFlowState with _$StoreOrderDetailsFlowState {
  const factory StoreOrderDetailsFlowState({
    /// The purchase the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required PurchaseId purchaseId,
  }) = _StoreOrderDetailsFlowState;
}
