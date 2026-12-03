// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'series_search_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class SeriesSearchState with _$SeriesSearchState {
  /// Nothing is searched: the field is empty. The recent searches show, most
  /// recent first. [clearFailed] when the last Clear could not remove them
  /// (they still show).
  const factory SeriesSearchState.idle({
    required List<String> history,
    @Default(false) bool clearFailed,
  }) = _Idle;

  /// [query]'s first page is on its way.
  const factory SeriesSearchState.searching({
    required String query,
    required RunFacets facets,
  }) = _Searching;

  /// [query] found runs: the pages loaded so far (a later page may be
  /// loading or failing: [PagedState.isLoadingMore], [PagedState.failure]).
  const factory SeriesSearchState.results({
    required String query,
    required PagedState<Run> page,
    required RunFacets facets,
  }) = _Results;

  /// [query] with [facets] found nothing. Not a failure: nothing to retry.
  const factory SeriesSearchState.empty({
    required String query,
    required RunFacets facets,
  }) = _Empty;

  /// [query]'s first page failed; Retry asks for it again. `McBloc` reports
  /// it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory SeriesSearchState.failure({
    required String query,
    required RunFacets facets,
    required ApiFailure error,
    StackTrace? stackTrace,
  }) = _Failure;
}
