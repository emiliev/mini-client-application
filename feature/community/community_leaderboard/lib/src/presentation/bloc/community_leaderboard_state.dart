// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'community_leaderboard_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class CommunityLeaderboardState with _$CommunityLeaderboardState {
  /// The first page is on its way.
  const factory CommunityLeaderboardState.loading() = _Loading;

  /// Something to show: items (perhaps loading or failing more), or a
  /// settled empty list.
  const factory CommunityLeaderboardState.success(PagedState<Leader> page) =
      _Success;

  /// The first page failed. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory CommunityLeaderboardState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
