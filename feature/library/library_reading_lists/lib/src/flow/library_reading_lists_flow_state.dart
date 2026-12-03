// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:library_reading_lists/src/domain/model/shelf.dart';

part 'library_reading_lists_flow_state.freezed.dart';

/// What the flow has selected, not which page shows (plan 01 §4.1): a
/// [preview] puts the preview page on top of the list. Pure Dart, so the
/// blocs that update it stay Flutter-free (R15).
@freezed
abstract class LibraryReadingListsFlowState
    with _$LibraryReadingListsFlowState {
  const factory LibraryReadingListsFlowState({
    /// The shelf whose preview is open: the summary the list loaded, so
    /// the preview needs no second request and the repository stays stateless.
    Shelf? preview,
  }) = _LibraryReadingListsFlowState;
}
