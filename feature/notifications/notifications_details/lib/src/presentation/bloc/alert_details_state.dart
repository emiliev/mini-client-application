// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'alert_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class AlertDetailsState with _$AlertDetailsState {
  /// The alert is on its way.
  const factory AlertDetailsState.loading() = _Loading;

  /// The alert.
  const factory AlertDetailsState.success(Alert alert) = _Success;

  /// No alert has this id (`404`). Not a failure: nothing to retry or report.
  const factory AlertDetailsState.notFound() = _NotFound;

  /// The alert could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory AlertDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
