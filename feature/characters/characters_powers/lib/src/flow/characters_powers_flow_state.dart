// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_powers/src/domain/model/power_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'characters_powers_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// power it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class CharactersPowersFlowState with _$CharactersPowersFlowState {
  const factory CharactersPowersFlowState({
    /// The power the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required PowerId powerId,
  }) = _CharactersPowersFlowState;
}
