// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'following_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class FollowingState with _$FollowingState {
  const factory FollowingState.loading() = _Loading;

  const factory FollowingState.ready(List<Run> following) = _Ready;

  const factory FollowingState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory FollowingState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
