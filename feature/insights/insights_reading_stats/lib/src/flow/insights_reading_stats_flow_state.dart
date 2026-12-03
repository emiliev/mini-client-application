// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'insights_reading_stats_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1). Pure Dart,
/// so the blocs that update it stay Flutter-free (R15).
@freezed
abstract class InsightsReadingStatsFlowState
    with _$InsightsReadingStatsFlowState {
  const factory InsightsReadingStatsFlowState() =
      _InsightsReadingStatsFlowState;
}
