// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'alert_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class AlertFavouriteEvent {
  const AlertFavouriteEvent();

  /// Reads whether the alert is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory AlertFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory AlertFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends AlertFavouriteEvent {
  const _Load();
}

final class _Toggle extends AlertFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends AlertFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends AlertFavouriteEvent {
  const _FavouritesChanged();
}
