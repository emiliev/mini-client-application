// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'creators_search_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1). Pure Dart,
/// so the bloc that reads it stays Flutter-free (R15).
@freezed
abstract class CreatorsSearchFlowState with _$CreatorsSearchFlowState {
  const factory CreatorsSearchFlowState({
    /// The query the flow opened with: the field starts with it and it is
    /// searched at once. Null (the flow treats a blank query as none) opens on
    /// the recent searches.
    String? initialQuery,
  }) = _CreatorsSearchFlowState;
}
