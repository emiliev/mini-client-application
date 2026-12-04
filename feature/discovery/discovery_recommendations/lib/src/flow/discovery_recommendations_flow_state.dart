// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:discovery_recommendations/src/domain/model/run.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discovery_recommendations_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class DiscoveryRecommendationsFlowState
    with _$DiscoveryRecommendationsFlowState {
  const factory DiscoveryRecommendationsFlowState({
    /// The run whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Run? preview,
  }) = _DiscoveryRecommendationsFlowState;
}
