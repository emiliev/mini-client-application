// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'series_issues_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class SeriesIssuesState with _$SeriesIssuesState {
  /// The first page is on its way.
  const factory SeriesIssuesState.loading() = _Loading;

  /// Something to show: items (perhaps loading or failing more), or a
  /// settled empty list.
  const factory SeriesIssuesState.success(PagedState<Issue> page) = _Success;

  /// The first page failed. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory SeriesIssuesState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
