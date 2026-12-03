// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_timeline/src/domain/model/moment_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'characters_timeline_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// moment it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class CharactersTimelineFlowState with _$CharactersTimelineFlowState {
  const factory CharactersTimelineFlowState({
    /// The moment the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required MomentId momentId,
  }) = _CharactersTimelineFlowState;
}
