// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:creators_details/src/domain/model/creator_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'creators_details_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// creator it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class CreatorsDetailsFlowState with _$CreatorsDetailsFlowState {
  const factory CreatorsDetailsFlowState({
    /// The creator the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required CreatorId creatorId,
  }) = _CreatorsDetailsFlowState;
}
