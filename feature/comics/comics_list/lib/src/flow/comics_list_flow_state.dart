// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_list/src/domain/model/issue.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'comics_list_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class ComicsListFlowState with _$ComicsListFlowState {
  const factory ComicsListFlowState({
    /// The issue whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Issue? preview,
  }) = _ComicsListFlowState;
}
