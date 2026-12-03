// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_collection_stats_flow_state.freezed.dart';

/// What the flow shows, not which page is on top (plan 01 §4.1). Pure Dart,
/// so the blocs that update it stay Flutter-free (R15).
@freezed
abstract class LibraryCollectionStatsFlowState
    with _$LibraryCollectionStatsFlowState {
  const factory LibraryCollectionStatsFlowState() =
      _LibraryCollectionStatsFlowState;
}
