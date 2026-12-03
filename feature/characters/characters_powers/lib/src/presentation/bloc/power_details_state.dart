// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'power_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class PowerDetailsState with _$PowerDetailsState {
  /// The power is on its way.
  const factory PowerDetailsState.loading() = _Loading;

  /// The power.
  const factory PowerDetailsState.success(Power power) = _Success;

  /// No power has this id (`404`). Not a failure: nothing to retry or report.
  const factory PowerDetailsState.notFound() = _NotFound;

  /// The power could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory PowerDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
