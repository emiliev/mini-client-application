// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notifications_details/src/domain/model/alert_id.dart';

part 'notifications_details_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// alert it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class NotificationsDetailsFlowState
    with _$NotificationsDetailsFlowState {
  const factory NotificationsDetailsFlowState({
    /// The alert the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required AlertId alertId,
  }) = _NotificationsDetailsFlowState;
}
