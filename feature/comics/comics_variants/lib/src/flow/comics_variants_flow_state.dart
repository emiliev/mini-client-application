// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:comics_variants/src/domain/model/issue_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'comics_variants_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// issue it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class ComicsVariantsFlowState with _$ComicsVariantsFlowState {
  const factory ComicsVariantsFlowState({
    /// The issue the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required IssueId issueId,
  }) = _ComicsVariantsFlowState;
}
