// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'places_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class PlacesState with _$PlacesState {
  const factory PlacesState.loading() = _Loading;

  const factory PlacesState.ready(List<Location> places) = _Ready;

  const factory PlacesState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory PlacesState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
