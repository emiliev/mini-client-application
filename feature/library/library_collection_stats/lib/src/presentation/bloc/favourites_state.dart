// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'favourites_bloc.dart';

/// A section's state (Tide's shape, R16).
@Freezed(copyWith: false)
sealed class FavouritesState with _$FavouritesState {
  const factory FavouritesState.loading() = _Loading;

  const factory FavouritesState.ready(List<Favourite> favourites) = _Ready;

  const factory FavouritesState.empty() = _Empty;

  @Implements<McFailureState>()
  const factory FavouritesState.failure(
    ApiFailure error, {
    StackTrace? stackTrace,
  }) = _Failure;
}
