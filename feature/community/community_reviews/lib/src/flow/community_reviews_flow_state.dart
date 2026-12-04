// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_reviews/src/domain/model/review.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_reviews_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class CommunityReviewsFlowState with _$CommunityReviewsFlowState {
  const factory CommunityReviewsFlowState({
    /// The review whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Review? preview,
  }) = _CommunityReviewsFlowState;
}
