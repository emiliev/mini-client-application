// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'moment_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class MomentDetailsState with _$MomentDetailsState {
  /// The moment is on its way.
  const factory MomentDetailsState.loading() = _Loading;

  /// The moment.
  const factory MomentDetailsState.success(Moment moment) = _Success;

  /// No moment has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory MomentDetailsState.notFound() = _NotFound;

  /// The moment could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory MomentDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
