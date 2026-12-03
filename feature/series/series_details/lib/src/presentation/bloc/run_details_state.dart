// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'run_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class RunDetailsState with _$RunDetailsState {
  /// The run is on its way.
  const factory RunDetailsState.loading() = _Loading;

  /// The run.
  const factory RunDetailsState.success(Run run) = _Success;

  /// No run has this id (`404`). Not a failure: nothing to retry or report.
  const factory RunDetailsState.notFound() = _NotFound;

  /// The run could not be loaded. `McBloc` reports it to monitoring (D-16).
  @Implements<McFailureState>()
  const factory RunDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
