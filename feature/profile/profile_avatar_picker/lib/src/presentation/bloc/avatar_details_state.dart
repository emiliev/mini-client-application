// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'avatar_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class AvatarDetailsState with _$AvatarDetailsState {
  /// The avatar is on its way.
  const factory AvatarDetailsState.loading() = _Loading;

  /// The avatar.
  const factory AvatarDetailsState.success(Avatar avatar) = _Success;

  /// No avatar has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory AvatarDetailsState.notFound() = _NotFound;

  /// The avatar could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory AvatarDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
