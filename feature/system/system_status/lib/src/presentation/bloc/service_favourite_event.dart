// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

part of 'service_favourite_bloc.dart';

/// What the favourite toggle asks for.
sealed class ServiceFavouriteEvent {
  const ServiceFavouriteEvent();

  /// Reads whether the service is a favourite (signed in), or shows it as not
  /// one (signed out).
  const factory ServiceFavouriteEvent.load() = _Load;

  /// The toggle was tapped (ignored while a sign-in or a write is in flight).
  const factory ServiceFavouriteEvent.toggle() = _Toggle;
}

final class _Load extends ServiceFavouriteEvent {
  const _Load();
}

final class _Toggle extends ServiceFavouriteEvent {
  const _Toggle();
}

/// Internal: `SessionReader.authState` changed (a sign-in or a sign-out,
/// here or anywhere else in the app).
final class _SessionChanged extends ServiceFavouriteEvent {
  const _SessionChanged();
}

/// Internal: someone else announced `DataChanged('favourites')` on the bus.
final class _FavouritesChanged extends ServiceFavouriteEvent {
  const _FavouritesChanged();
}
