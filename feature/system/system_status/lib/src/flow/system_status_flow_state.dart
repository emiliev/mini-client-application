// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:system_status/src/domain/model/service_id.dart';

part 'system_status_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// service it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class SystemStatusFlowState with _$SystemStatusFlowState {
  const factory SystemStatusFlowState({
    /// The service the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required ServiceId serviceId,
  }) = _SystemStatusFlowState;
}
