// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'power_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class PowerFavouriteEvent {
  const PowerFavouriteEvent();

  /// Reads whether the power is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory PowerFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory PowerFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends PowerFavouriteEvent {
  const _Load();
}

final class _Toggle extends PowerFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends PowerFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends PowerFavouriteEvent {
  const _FavouritesChanged();
}
