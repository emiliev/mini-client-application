// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'issue_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class IssueDetailsState with _$IssueDetailsState {
  /// The issue is on its way.
  const factory IssueDetailsState.loading() = _Loading;

  /// The issue.
  const factory IssueDetailsState.success(Issue issue) = _Success;

  /// No issue has this id (`404`). Not a failure: nothing to retry or report.
  const factory IssueDetailsState.notFound() = _NotFound;

  /// The issue could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory IssueDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
