// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'profile_achievements_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class ProfileAchievementsState with _$ProfileAchievementsState {
  /// The first page is on its way.
  const factory ProfileAchievementsState.loading() = _Loading;

  /// Something to show: items (perhaps loading or failing more), or a
  /// settled empty list.
  const factory ProfileAchievementsState.success(PagedState<Achievement> page) =
      _Success;

  /// The first page failed. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory ProfileAchievementsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
