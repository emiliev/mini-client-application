// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'teams_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class TeamsState with _$TeamsState {
  const factory TeamsState.loading() = _Loading;

  const factory TeamsState.ready(List<Team> teams) = _Ready;

  const factory TeamsState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory TeamsState.failure(ApiFailure error, {StackTrace? stackTrace}) =
      _Failure;
}
