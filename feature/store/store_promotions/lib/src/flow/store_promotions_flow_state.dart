// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:store_promotions/src/domain/model/promotion.dart';

part 'store_promotions_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class StorePromotionsFlowState with _$StorePromotionsFlowState {
  const factory StorePromotionsFlowState({
    /// The promotion whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Promotion? preview,
  }) = _StorePromotionsFlowState;
}
