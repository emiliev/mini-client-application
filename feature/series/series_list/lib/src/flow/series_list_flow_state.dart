// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:series_list/src/domain/model/run.dart';

part 'series_list_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class SeriesListFlowState with _$SeriesListFlowState {
  const factory SeriesListFlowState({
    /// The run whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Run? preview,
  }) = _SeriesListFlowState;
}
