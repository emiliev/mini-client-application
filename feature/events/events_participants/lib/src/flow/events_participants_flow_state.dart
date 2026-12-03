// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:events_participants/src/domain/model/event_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_participants_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// event it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class EventsParticipantsFlowState with _$EventsParticipantsFlowState {
  const factory EventsParticipantsFlowState({
    /// The event the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required EventId eventId,
  }) = _EventsParticipantsFlowState;
}
