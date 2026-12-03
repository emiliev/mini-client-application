// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'issue_favourite_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16).
@freezed
sealed class IssueFavouriteState with _$IssueFavouriteState {
  /// Reading the flag (signed in only); the toggle waits.
  const factory IssueFavouriteState.loading() = _Loading;

  /// The app is signing someone in for this tap (`requestSignIn()`); the
  /// toggle waits and still offers to add.
  const factory IssueFavouriteState.signingIn() = _SigningIn;

  /// The toggle shows [favourite]. [saving] while a write is in flight;
  /// [favourite] is then already the value being written (optimistic).
  const factory IssueFavouriteState.ready({
    required bool favourite,
    @Default(false) bool saving,
  }) = _Ready;

  /// The flag could not be read; the toggle shows "not a favourite" and an
  /// inline error. `McBloc` reports it to monitoring.
  @Implements<McFailureState>()
  const factory IssueFavouriteState.loadFailed(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _LoadFailed;

  /// A write failed: the toggle is back at [favourite], the value before the
  /// tap, with an inline error. `McBloc` reports it to monitoring.
  @Implements<McFailureState>()
  const factory IssueFavouriteState.saveFailed(
    ApiFailure error, {
    required bool favourite,
    StackTrace? stackTrace,
  }) = _SaveFailed;
}
