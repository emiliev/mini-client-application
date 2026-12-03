// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'teams_builder_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1). Pure Dart,
/// so the bloc that reads it stays Flutter-free (R15).
@freezed
abstract class TeamsBuilderFlowState with _$TeamsBuilderFlowState {
  const factory TeamsBuilderFlowState({
    /// The deepest open step page (0 to 2). The bloc mirrors the wizard's step here.
    @Default(0) int step,
  }) = _TeamsBuilderFlowState;
}
