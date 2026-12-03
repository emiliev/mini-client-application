// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'team_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class TeamDetailsState with _$TeamDetailsState {
  /// The team is on its way.
  const factory TeamDetailsState.loading() = _Loading;

  /// The team.
  const factory TeamDetailsState.success(Team team) = _Success;

  /// No team has this id (`404`). Not a failure: nothing to retry or report.
  const factory TeamDetailsState.notFound() = _NotFound;

  /// The team could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory TeamDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
