// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'locations_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class LocationsState with _$LocationsState {
  const factory LocationsState.loading() = _Loading;

  const factory LocationsState.ready(List<Location> locations) = _Ready;

  const factory LocationsState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory LocationsState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
