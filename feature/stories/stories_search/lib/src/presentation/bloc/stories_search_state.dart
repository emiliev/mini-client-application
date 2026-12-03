// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'stories_search_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class StoriesSearchState with _$StoriesSearchState {
  /// Nothing is searched: the field is empty. The recent searches show, most
  /// recent first. [clearFailed] when the last Clear could not remove them
  /// (they still show).
  const factory StoriesSearchState.idle({
    required List<String> history,
    @Default(false) bool clearFailed,
  }) = _Idle;

  /// [query]'s first page is on its way.
  const factory StoriesSearchState.searching({
    required String query,
    required StoryFacets facets,
  }) = _Searching;

  /// [query] found stories: the pages loaded so far (a later page may be
  /// loading or failing: [PagedState.isLoadingMore], [PagedState.failure]).
  const factory StoriesSearchState.results({
    required String query,
    required PagedState<Story> page,
    required StoryFacets facets,
  }) = _Results;

  /// [query] with [facets] found nothing. Not a failure: nothing to retry.
  const factory StoriesSearchState.empty({
    required String query,
    required StoryFacets facets,
  }) = _Empty;

  /// [query]'s first page failed; Retry asks for it again. `McBloc` reports
  /// it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory StoriesSearchState.failure({
    required String query,
    required StoryFacets facets,
    required ApiFailure error,
    StackTrace? stackTrace,
  }) = _Failure;
}
