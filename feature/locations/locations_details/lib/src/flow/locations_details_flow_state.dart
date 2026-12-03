// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:locations_details/src/domain/model/location_id.dart';

part 'locations_details_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1): the
/// location it opened on. Pure Dart, so the blocs that read it stay
/// Flutter-free (R15).
@freezed
abstract class LocationsDetailsFlowState with _$LocationsDetailsFlowState {
  const factory LocationsDetailsFlowState({
    /// The location the flow opened on; the flow starts from the id alone (plan 01 §4.4).
    required LocationId locationId,
  }) = _LocationsDetailsFlowState;
}
