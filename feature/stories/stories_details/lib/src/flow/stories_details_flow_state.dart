// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stories_details/src/domain/model/story_id.dart';

part 'stories_details_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// story it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class StoriesDetailsFlowState with _$StoriesDetailsFlowState {
  const factory StoriesDetailsFlowState({
    /// The story the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required StoryId storyId,
  }) = _StoriesDetailsFlowState;
}
