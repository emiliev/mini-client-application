// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'location_details_bloc.dart';

/// Tide's state shape: private cases read with `state.when` (R16); freezed 4
/// adds only `sealed`.
@freezed
sealed class LocationDetailsState with _$LocationDetailsState {
  /// The location is on its way.
  const factory LocationDetailsState.loading() = _Loading;

  /// The location.
  const factory LocationDetailsState.success(Location location) = _Success;

  /// No location has this id (`404`). Not a failure: nothing to retry or
  /// report.
  const factory LocationDetailsState.notFound() = _NotFound;

  /// The location could not be loaded. `McBloc` reports it to monitoring
  /// (D-16).
  @Implements<McFailureState>()
  const factory LocationDetailsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
