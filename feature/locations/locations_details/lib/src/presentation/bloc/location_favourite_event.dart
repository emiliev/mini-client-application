// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'location_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class LocationFavouriteEvent {
  const LocationFavouriteEvent();

  /// Reads whether the location is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory LocationFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory LocationFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends LocationFavouriteEvent {
  const _Load();
}

final class _Toggle extends LocationFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends LocationFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends LocationFavouriteEvent {
  const _FavouritesChanged();
}
