// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'shelves_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class ShelvesState with _$ShelvesState {
  const factory ShelvesState.loading() = _Loading;

  const factory ShelvesState.ready(List<Shelf> shelves) = _Ready;

  const factory ShelvesState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory ShelvesState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
