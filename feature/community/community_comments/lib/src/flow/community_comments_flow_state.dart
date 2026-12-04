// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:community_comments/src/domain/model/comment.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_comments_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class CommunityCommentsFlowState with _$CommunityCommentsFlowState {
  const factory CommunityCommentsFlowState({
    /// The comment whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Comment? preview,
  }) = _CommunityCommentsFlowState;
}
