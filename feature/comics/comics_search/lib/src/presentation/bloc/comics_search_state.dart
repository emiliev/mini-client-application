// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'comics_search_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class ComicsSearchState with _$ComicsSearchState {
  /// Nothing is searched: the field is empty. The recent searches show, most
  /// recent first. [clearFailed] when the last Clear could not remove them
  /// (they still show).
  const factory ComicsSearchState.idle({
    required List<String> history,
    @Default(false) bool clearFailed,
  }) = _Idle;

  /// [query]'s first page is on its way.
  const factory ComicsSearchState.searching({
    required String query,
    required IssueFacets facets,
  }) = _Searching;

  /// [query] found issues: the pages loaded so far (a later page may be
  /// loading or failing: [PagedState.isLoadingMore], [PagedState.failure]).
  const factory ComicsSearchState.results({
    required String query,
    required PagedState<Issue> page,
    required IssueFacets facets,
  }) = _Results;

  /// [query] with [facets] found nothing. Not a failure: nothing to retry.
  const factory ComicsSearchState.empty({
    required String query,
    required IssueFacets facets,
  }) = _Empty;

  /// [query]'s first page failed; Retry asks for it again. `McBloc` reports
  /// it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory ComicsSearchState.failure({
    required String query,
    required IssueFacets facets,
    required ApiFailure error,
    StackTrace? stackTrace,
  }) = _Failure;
}
