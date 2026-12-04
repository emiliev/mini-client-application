// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'issues_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class IssuesState with _$IssuesState {
  const factory IssuesState.loading() = _Loading;

  const factory IssuesState.ready(List<Issue> issues) = _Ready;

  const factory IssuesState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory IssuesState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
