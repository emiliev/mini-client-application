// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_chronology/src/domain/model/event.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_chronology_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class EventsChronologyFlowState with _$EventsChronologyFlowState {
  const factory EventsChronologyFlowState({
    /// The event whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Event? preview,
  }) = _EventsChronologyFlowState;
}
