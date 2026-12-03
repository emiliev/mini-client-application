// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:characters_appearances/src/domain/model/appearance.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'characters_appearances_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class CharactersAppearancesFlowState
    with _$CharactersAppearancesFlowState {
  const factory CharactersAppearancesFlowState({
    /// The appearance whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Appearance? preview,
  }) = _CharactersAppearancesFlowState;
}
